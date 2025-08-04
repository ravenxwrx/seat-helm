# SeAT Helm Chart

This is a SeAT Helm chart I made for myself to make it easier to deploy SeAT on Kubernetes.
Feel free to use it, modify it, whatever but this is not meant to be a generic chart and as such if you need any changes to fit your usecase you'll have to read up on Helm and do it yourself.

## Usage:

Clone, change values and run `helm upgrade --install . seat`

The chart uses nginx ingress if the ingress is enabled.