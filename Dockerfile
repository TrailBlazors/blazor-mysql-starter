# Stage 1: Build
FROM mcr.microsoft.com/dotnet/sdk:9.0 AS build
WORKDIR /src

COPY BlazorMySqlStarter/*.csproj BlazorMySqlStarter/
RUN dotnet restore "BlazorMySqlStarter/BlazorMySqlStarter.csproj"
COPY BlazorMySqlStarter/ BlazorMySqlStarter/
WORKDIR /src/BlazorMySqlStarter
RUN dotnet build "BlazorMySqlStarter.csproj" -c Release -o /app/build

# Stage 2: Publish
FROM build AS publish
RUN dotnet publish "BlazorMySqlStarter.csproj" -c Release -o /app/publish /p:UseAppHost=false

# Stage 3: Runtime
FROM mcr.microsoft.com/dotnet/aspnet:9.0 AS final
WORKDIR /app
EXPOSE 8080
COPY --from=publish /app/publish .
ENTRYPOINT ["dotnet", "BlazorMySqlStarter.dll"]