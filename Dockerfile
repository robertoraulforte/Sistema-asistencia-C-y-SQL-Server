# Imagen base con .NET SDK
FROM mcr.microsoft.com/dotnet/sdk:8.0

WORKDIR /app

# Copiar los archivos del proyecto
COPY . ./

# Restaurar dependencias
RUN dotnet restore

# Compilar el proyecto
RUN dotnet build -c Release -o out

# Exponer el puerto del backend
EXPOSE 5000

CMD ["dotnet", "run", "--urls", "http://0.0.0.0:5000"]
