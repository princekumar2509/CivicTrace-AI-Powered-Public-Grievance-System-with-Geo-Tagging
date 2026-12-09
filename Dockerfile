ARG REG=mcr
ARG ORG=microsoft
ARG TLD=com

# Build stage
FROM ${REG}.${ORG}.${TLD}/dotnet/sdk:8.0 AS build
WORKDIR /src
COPY . .
RUN dotnet restore "PublicGrievanceSystem.csproj"
RUN dotnet publish "PublicGrievanceSystem.csproj" -c Release -o /app/publish

# Runtime stage
FROM ${REG}.${ORG}.${TLD}/dotnet/aspnet:8.0 AS final
WORKDIR /app
COPY --from=build /app/publish .
ENV ASPNETCORE_URLS=http://+:8080
EXPOSE 8080
ENTRYPOINT ["dotnet", "PublicGrievanceSystem.dll"]
