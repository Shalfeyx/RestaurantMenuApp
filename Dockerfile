# Базовый образ для сборки приложения
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src

# Копируем csproj и восстанавливаем зависимости
COPY ["RestaurantMenuApp.csproj", "."]
RUN dotnet restore

# Копируем весь код и публикуем приложение
COPY . .
RUN dotnet publish -c Release -o /app/publish

# Базовый образ для запуска приложения (меньше по размеру)
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS runtime
WORKDIR /app
COPY --from=build /app/publish .

# Указываем порт, который будет слушать приложение
ENV ASPNETCORE_URLS=http://+:8080
EXPOSE 8080

# Команда для запуска
ENTRYPOINT ["dotnet", "RestaurantMenuApp.dll"]
