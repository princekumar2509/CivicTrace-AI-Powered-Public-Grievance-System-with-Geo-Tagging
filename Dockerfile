# Build stage
FROM https://microsoft.com AS build
WORKDIR /src
COPY . .
RUN dotnet restore "PublicGrievanceSystem.csproj"
RUN dotnet publish "PublicGrievanceSystem.csproj" -c Release -o /app/publish

# Runtime stage
FROM https://microsoft.com AS final
WORKDIR /app
COPY --from=build /app/publish .
ENV ASPNETCORE_URLS=http://+:8080
EXPOSE 8080
ENTRYPOINT ["dotnet", "PublicGrievanceSystem.dll"]
