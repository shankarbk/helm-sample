{{/* 
My Custom Template 
*/}}
{{- define "my-first-chart.mytemplate" -}}
{{- default "Default Value" .Values.my.custom.returnString -}}
{{- end }}

{{/*
Block - 1
*/}}
{{- define "my-first-chart.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Block -1 Explanation
This block defines a Helm template named "my-first-chart.name". 
--> Produces a clean chart name
It generates the name of the chart by checking if a custom name is provided in the values file(values.yaml) under "nameOverride". 
If not, it defaults to the chart's original name. 
The resulting name is truncated to a maximum of 63 characters and any trailing hyphens are removed to ensure compliance with Kubernetes naming conventions.
*/}}

{{/*
Block - 2
*/}}
{{- define "my-first-chart.fullname" -}}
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
Block -2 Explanation:
This block defines a Helm template named "my-first-chart.fullname". 
--> It Makes sure that, it meets Kubernetes name-length restrictions.
It generates a fully qualified name for the application based on the release name and chart name. 
If a custom full name is provided in the values file under "fullnameOverride", it uses that name instead. 
If the release name already contains the chart name, it simply uses the release name. 
Otherwise, it concatenates the release name and chart name with a hyphen. 
The resulting name is truncated to a maximum of 63 characters and any trailing hyphens are removed to ensure compliance with Kubernetes naming conventions.
*/}}

{{/*
Block - 3
*/}}
{{- define "my-first-chart.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Block -3 Explanation:
This block defines a Helm template named "my-first-chart.chart". 
-->it is used in labels.
It generates a string that combines the chart's name and version, separated by a hyphen. 
Any "+" characters in the version are replaced with underscores to ensure compatibility with Kubernetes naming conventions. 
The resulting string is truncated to a maximum of 63 characters and any trailing hyphens are removed.
*/}}    

{{/* 
Block - 4
*/}}
{{- define "my-first-chart.instance" -}}
{{- .Release.Name -}}
{{- end }}

{{/*
Block -4 Explanation:
This block defines a Helm template named "my-first-chart.instance". 
--> This helper function returns the Helm release name for use anywhere in your chart.
which is the Helm release name (the name you specify when running helm install). 
This name is used to uniquely identify the instance of the application deployed by the Helm chart.
*/}}

{{/*
Block -5 (Common labels)
*/}}
{{- define "my-first-chart.labels" -}}
helm.sh/chart: {{ include "my-first-chart.chart" . }}
{{ include "my-first-chart.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Block -5 Explanation:
This block defines a Helm template named "my-first-chart.labels". 
--> It is the Central place for Kubernetes labels
It generates a set of common labels for Kubernetes resources associated with the Helm chart. 
The labels include the chart name and version, selector labels (defined in another template), the application version (if specified), and the name of the release service managing the resources. 
These labels help in identifying and managing the resources created by the Helm chart.
*/}}

{{/* 
Block - 6 (Selector labels)
*/}}
{{- define "my-first-chart.selectorLabels" -}}
app.kubernetes.io/name: {{ include "my-first-chart.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Block -6 Explanation:
This block defines a Helm template named "my-first-chart.selectorLabels". 
--> Used in Deployments, Services, etc.
It generates a set of selector labels for Kubernetes resources associated with the Helm chart. 
The labels include the application name (derived from the chart name) and the instance name (derived from the release name). 
These labels are used to uniquely identify and select resources created by the Helm chart.
*/}}

{{/* 
Block - 7 (Create the name of the service account to use)
*/}}
{{- define "my-first-chart.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "my-first-chart.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
Block -7 Explanation
This block defines a Helm template named "my-first-chart.serviceAccountName". 
--> Chooses service account name based on values.
It generates the name of the service account to be used by the application. 
If the values file(values.yaml) indicates that a service account should be created (serviceAccount.create is true), 
it uses either a custom name provided in the values file (serviceAccount.name) or defaults to the fully qualified name of the application. 
If no service account is to be created, it defaults to using the "default" service account or a custom name if provided.
*/}}
