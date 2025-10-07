#!/bin/bash

# Script para cargar perfiles FHIR peruanos al servidor HAPI FHIR

FHIR_SERVER="http://localhost:8080/fhir"
PROFILES_DIR="src/main/resources/profiles"

echo "Cargando perfiles FHIR peruanos..."

# Cargar perfil PacientePe
echo "Cargando PacientePe..."
curl -X POST "$FHIR_SERVER/StructureDefinition" \
  -H "Content-Type: application/json" \
  -d @"$PROFILES_DIR/PacientePe.json"

echo -e "\n"

# Cargar perfil ObservacionLaboratorioPe
echo "Cargando ObservacionLaboratorioPe..."
curl -X POST "$FHIR_SERVER/StructureDefinition" \
  -H "Content-Type: application/json" \
  -d @"$PROFILES_DIR/ObservacionLaboratorioPe.json"

echo -e "\n"
echo "Perfiles cargados exitosamente!"

# Verificar que se cargaron correctamente
echo "Verificando perfiles cargados..."
curl -X GET "$FHIR_SERVER/StructureDefinition?url=https://minsa.gob.pe/fhir/StructureDefinition/PacientePe"
echo -e "\n"
curl -X GET "$FHIR_SERVER/StructureDefinition?url=https://minsa.gob.pe/fhir/StructureDefinition/ObservacionLaboratorioPe"