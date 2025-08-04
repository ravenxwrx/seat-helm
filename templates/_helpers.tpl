{{/*
Expand the name of the chart.
*/}}
{{- define "seat.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "seat.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "seat.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "seat.labels" -}}
helm.sh/chart: {{ include "seat.chart" . }}
{{ include "seat.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "seat.selectorLabels" -}}
app.kubernetes.io/name: {{ include "seat.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "seat.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "seat.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{- define "seat.service.mariadb" -}}
{{- printf "%s-mariadb" (include "seat.fullname" .) }}
{{- end }}

{{- define "seat.service.redis" -}}
{{- printf "%s-redis" (include "seat.fullname" .) }}
{{- end }}

{{- define "seat.mariadb.secretName" -}}
{{ printf "%s-mariadb-secret" (include "seat.fullname" .) }}
{{- end }}

{{- define "seat.seat.secretName" -}}
{{ printf "%s-seat-secret" (include "seat.fullname" .) }}
{{- end }}

{{- define "seat.mariadb.pvcName" -}}
{{ printf "%s-mariadb-pvc" (include "seat.fullname" .) }}
{{- end }}

{{- define "seat.seat.pvcName" -}}
{{ printf "%s-seat-pvc" (include "seat.fullname" .) }}
{{- end }}

{{- define "seat.redis.pvcName" -}}
{{ printf "%s-redis-pvc" (include "seat.fullname" .) }}
{{- end }}

{{- define "seat.seat.configmapName" -}}
{{ printf "%s-seat-config" (include "seat.fullname" .) }}
{{- end }}