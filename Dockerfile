# Stage 1: Build the application
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build

WORKDIR /src

# Copy project files first
COPY src/HouseBoat.API/HouseBoat.API.csproj src/HouseBoat.API/
COPY src/HouseBoat.Application/HouseBoat.Application.csproj src/HouseBoat.Application/
COPY src/HouseBoat.Domain/HouseBoat.Domain.csproj src/HouseBoat.Domain/
COPY src/HouseBoat.Infrastructure/HouseBoat.Infrastructure.csproj src/HouseBoat.Infrastructure/
COPY src/HouseBoat.Persistence/HouseBoat.Persistence.csproj src/HouseBoat.Persistence/

# Restore dependencies
RUN dotnet restore src/HouseBoat.API/HouseBoat.API.csproj

# Copy the remaining source code
COPY . .

# Publish the API
RUN dotnet publish src/HouseBoat.API/HouseBoat.API.csproj \
    -c Release \
    -o /app/publish \
    --no-restore


# Stage 2: Run the application
FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS final

WORKDIR /app

COPY --from=build /app/publish .

EXPOSE 8080

ENTRYPOINT ["dotnet", "HouseBoat.API.dll"]