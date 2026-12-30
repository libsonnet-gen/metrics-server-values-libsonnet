{
  addonResizer: {
    image: {
      // Default: `"registry.k8s.io/autoscaling/addon-resizer"`
      withRepository(repository): { addonResizer+: { image+: { repository: repository } } },
      // Default: `"1.8.23"`
      withTag(tag): { addonResizer+: { image+: { tag: tag } } },
    },
    nanny: {
      // Default: `"0m"`
      withCpu(cpu): { addonResizer+: { nanny+: { cpu: cpu } } },
      // Default: `"1m"`
      withExtraCpu(extraCpu): { addonResizer+: { nanny+: { extraCpu: extraCpu } } },
      // Default: `"2Mi"`
      withExtraMemory(extraMemory): { addonResizer+: { nanny+: { extraMemory: extraMemory } } },
      // Default: `"0Mi"`
      withMemory(memory): { addonResizer+: { nanny+: { memory: memory } } },
      // Default: `100`
      withMinClusterSize(minClusterSize): { addonResizer+: { nanny+: { minClusterSize: minClusterSize } } },
      // Default: `300000`
      withPollPeriod(pollPeriod): { addonResizer+: { nanny+: { pollPeriod: pollPeriod } } },
      // Default: `5`
      withThreshold(threshold): { addonResizer+: { nanny+: { threshold: threshold } } },
    },
    resources: {
      limits: {
        // Default: `"40m"`
        withCpu(cpu): { addonResizer+: { resources+: { limits+: { cpu: cpu } } } },
        // Default: `"25Mi"`
        withMemory(memory): { addonResizer+: { resources+: { limits+: { memory: memory } } } },
      },
      requests: {
        // Default: `"40m"`
        withCpu(cpu): { addonResizer+: { resources+: { requests+: { cpu: cpu } } } },
        // Default: `"25Mi"`
        withMemory(memory): { addonResizer+: { resources+: { requests+: { memory: memory } } } },
      },
      withLimits(limits): { addonResizer+: { resources+: { limits: limits } } },
      // **Note:** This function merges passed data with existing values
      withLimitsMixin(limits): { addonResizer+: { resources+: { limits+: limits } } },
      withRequests(requests): { addonResizer+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { addonResizer+: { resources+: { requests+: requests } } },
    },
    securityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { addonResizer+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { addonResizer+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { addonResizer+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { addonResizer+: { securityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { addonResizer+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { addonResizer+: { securityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { addonResizer+: { securityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { addonResizer+: { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { addonResizer+: { securityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Default: `1000`
      withRunAsUser(runAsUser): { addonResizer+: { securityContext+: { runAsUser: runAsUser } } },
      withSeccompProfile(seccompProfile): { addonResizer+: { securityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { addonResizer+: { securityContext+: { seccompProfile+: seccompProfile } } },
    },
    // Default: `false`
    withEnabled(enabled): { addonResizer+: { enabled: enabled } },
    withImage(image): { addonResizer+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { addonResizer+: { image+: image } },
    withNanny(nanny): { addonResizer+: { nanny: nanny } },
    // **Note:** This function merges passed data with existing values
    withNannyMixin(nanny): { addonResizer+: { nanny+: nanny } },
    withResources(resources): { addonResizer+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { addonResizer+: { resources+: resources } },
    withSecurityContext(securityContext): { addonResizer+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { addonResizer+: { securityContext+: securityContext } },
  },
  apiService: {
    // Annotations to add to the API service
    withAnnotations(annotations): { apiService+: { annotations: annotations } },
    // Annotations to add to the API service
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { apiService+: { annotations+: annotations } },
    // The PEM encoded CA bundle for TLS verification
    //
    // Default: `""`
    withCaBundle(caBundle): { apiService+: { caBundle: caBundle } },
    // You typically want this enabled! If you disable API service creation you have to manage it outside of this chart for e.g horizontal pod autoscaling to work with this release.
    //
    // Default: `true`
    withCreate(create): { apiService+: { create: create } },
    // Specifies whether to skip TLS verification
    //
    // Default: `true`
    withInsecureSkipTLSVerify(insecureSkipTLSVerify): { apiService+: { insecureSkipTLSVerify: insecureSkipTLSVerify } },
  },
  hostNetwork: {
    // You would require this enabled if you use alternate overlay networking for pods and API server unable to communicate with metrics-server. As an example, this is required if you use Weave network on EKS
    //
    // Default: `false`
    withEnabled(enabled): { hostNetwork+: { enabled: enabled } },
  },
  image: {
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // Default: `"registry.k8s.io/metrics-server/metrics-server"`
    withRepository(repository): { image+: { repository: repository } },
    // Overrides the image tag whose default is v{{ .Chart.AppVersion }}
    //
    // Default: `""`
    withTag(tag): { image+: { tag: tag } },
  },
  livenessProbe: {
    httpGet: {
      // Default: `"/livez"`
      withPath(path): { livenessProbe+: { httpGet+: { path: path } } },
      // Default: `"https"`
      withPort(port): { livenessProbe+: { httpGet+: { port: port } } },
      // Default: `"HTTPS"`
      withScheme(scheme): { livenessProbe+: { httpGet+: { scheme: scheme } } },
    },
    // Default: `3`
    withFailureThreshold(failureThreshold): { livenessProbe+: { failureThreshold: failureThreshold } },
    withHttpGet(httpGet): { livenessProbe+: { httpGet: httpGet } },
    // **Note:** This function merges passed data with existing values
    withHttpGetMixin(httpGet): { livenessProbe+: { httpGet+: httpGet } },
    // Default: `0`
    withInitialDelaySeconds(initialDelaySeconds): { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Default: `10`
    withPeriodSeconds(periodSeconds): { livenessProbe+: { periodSeconds: periodSeconds } },
  },
  // Transforms each element using the function f.
  mapArgs(f): { args: std.map(f, super.args) },
  // Transforms each element using the function f.
  mapDefaultArgs(f): { defaultArgs: std.map(f, super.defaultArgs) },
  // Transforms each element using the function f.
  mapExtraVolumeMounts(f): { extraVolumeMounts: std.map(f, super.extraVolumeMounts) },
  // Transforms each element using the function f.
  mapExtraVolumes(f): { extraVolumes: std.map(f, super.extraVolumes) },
  // Transforms each element using the function f.
  mapImagePullSecrets(f): { imagePullSecrets: std.map(f, super.imagePullSecrets) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  // Transforms each element using the function f.
  mapTopologySpreadConstraints(f): { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) },
  metrics: {
    // Default: `false`
    withEnabled(enabled): { metrics+: { enabled: enabled } },
  },
  podDisruptionBudget: {
    // https://kubernetes.io/docs/tasks/run-application/configure-pdb/
    //
    // Default: `false`
    withEnabled(enabled): { podDisruptionBudget+: { enabled: enabled } },
    withMaxUnavailable(maxUnavailable): { podDisruptionBudget+: { maxUnavailable: maxUnavailable } },
    withMinAvailable(minAvailable): { podDisruptionBudget+: { minAvailable: minAvailable } },
    withUnhealthyPodEvictionPolicy(unhealthyPodEvictionPolicy): { podDisruptionBudget+: { unhealthyPodEvictionPolicy: unhealthyPodEvictionPolicy } },
  },
  rbac: {
    // Specifies whether RBAC resources should be created
    //
    // Default: `true`
    withCreate(create): { rbac+: { create: create } },
    // Default: `false`
    withPspEnabled(pspEnabled): { rbac+: { pspEnabled: pspEnabled } },
  },
  readinessProbe: {
    httpGet: {
      // Default: `"/readyz"`
      withPath(path): { readinessProbe+: { httpGet+: { path: path } } },
      // Default: `"https"`
      withPort(port): { readinessProbe+: { httpGet+: { port: port } } },
      // Default: `"HTTPS"`
      withScheme(scheme): { readinessProbe+: { httpGet+: { scheme: scheme } } },
    },
    // Default: `3`
    withFailureThreshold(failureThreshold): { readinessProbe+: { failureThreshold: failureThreshold } },
    withHttpGet(httpGet): { readinessProbe+: { httpGet: httpGet } },
    // **Note:** This function merges passed data with existing values
    withHttpGetMixin(httpGet): { readinessProbe+: { httpGet+: httpGet } },
    // Default: `20`
    withInitialDelaySeconds(initialDelaySeconds): { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Default: `10`
    withPeriodSeconds(periodSeconds): { readinessProbe+: { periodSeconds: periodSeconds } },
  },
  // See https://github.com/kubernetes-sigs/metrics-server#scaling
  resources: {
    requests: {
      // Default: `"100m"`
      withCpu(cpu): { resources+: { requests+: { cpu: cpu } } },
      // Default: `"200Mi"`
      withMemory(memory): { resources+: { requests+: { memory: memory } } },
    },
    withRequests(requests): { resources+: { requests: requests } },
    // **Note:** This function merges passed data with existing values
    withRequestsMixin(requests): { resources+: { requests+: requests } },
  },
  securityContext: {
    capabilities: {
      // Transforms each element using the function f.
      mapDrop(f): { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } },
      withDrop(drop): { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } },
      // **Note:** This function appends passed data to existing values
      withDropMixin(drop): { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } },
    },
    seccompProfile: {
      // Default: `"RuntimeDefault"`
      withType(type): { securityContext+: { seccompProfile+: { type: type } } },
    },
    // Default: `false`
    withAllowPrivilegeEscalation(allowPrivilegeEscalation): { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } },
    withCapabilities(capabilities): { securityContext+: { capabilities: capabilities } },
    // **Note:** This function merges passed data with existing values
    withCapabilitiesMixin(capabilities): { securityContext+: { capabilities+: capabilities } },
    // Default: `true`
    withReadOnlyRootFilesystem(readOnlyRootFilesystem): { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } },
    // Default: `true`
    withRunAsNonRoot(runAsNonRoot): { securityContext+: { runAsNonRoot: runAsNonRoot } },
    // Default: `1000`
    withRunAsUser(runAsUser): { securityContext+: { runAsUser: runAsUser } },
    withSeccompProfile(seccompProfile): { securityContext+: { seccompProfile: seccompProfile } },
    // **Note:** This function merges passed data with existing values
    withSeccompProfileMixin(seccompProfile): { securityContext+: { seccompProfile+: seccompProfile } },
  },
  service: {
    withAnnotations(annotations): { service+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { service+: { annotations+: annotations } },
    withLabels(labels): { service+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { service+: { labels+: labels } },
    // Default: `443`
    withPort(port): { service+: { port: port } },
    // Default: `"ClusterIP"`
    withType(type): { service+: { type: type } },
  },
  serviceAccount: {
    // Transforms each element using the function f.
    mapSecrets(f): { serviceAccount+: { secrets: std.map(f, super.secrets) } },
    // Annotations to add to the service account
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // Annotations to add to the service account
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Specifies whether a service account should be created
    //
    // Default: `true`
    withCreate(create): { serviceAccount+: { create: create } },
    // The name of the service account to use. If not set and create is true, a name is generated using the fullname template
    //
    // Default: `""`
    withName(name): { serviceAccount+: { name: name } },
    // The list of secrets mountable by this service account. See https://kubernetes.io/docs/reference/labels-annotations-taints/#enforce-mountable-secrets
    withSecrets(secrets): { serviceAccount+: { secrets: if std.isArray(v=secrets) then secrets else [secrets] } },
    // The list of secrets mountable by this service account. See https://kubernetes.io/docs/reference/labels-annotations-taints/#enforce-mountable-secrets
    //
    // **Note:** This function appends passed data to existing values
    withSecretsMixin(secrets): { serviceAccount+: { secrets+: if std.isArray(v=secrets) then secrets else [secrets] } },
  },
  serviceMonitor: {
    // Transforms each element using the function f.
    mapMetricRelabelings(f): { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } },
    // Transforms each element using the function f.
    mapRelabelings(f): { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } },
    withAdditionalLabels(additionalLabels): { serviceMonitor+: { additionalLabels: additionalLabels } },
    // **Note:** This function merges passed data with existing values
    withAdditionalLabelsMixin(additionalLabels): { serviceMonitor+: { additionalLabels+: additionalLabels } },
    // Default: `false`
    withEnabled(enabled): { serviceMonitor+: { enabled: enabled } },
    // Default: `"1m"`
    withInterval(interval): { serviceMonitor+: { interval: interval } },
    withMetricRelabelings(metricRelabelings): { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } },
    // **Note:** This function appends passed data to existing values
    withMetricRelabelingsMixin(metricRelabelings): { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } },
    withRelabelings(relabelings): { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } },
    // **Note:** This function appends passed data to existing values
    withRelabelingsMixin(relabelings): { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } },
    // Default: `"10s"`
    withScrapeTimeout(scrapeTimeout): { serviceMonitor+: { scrapeTimeout: scrapeTimeout } },
  },
  tls: {
    certManager: {
      existingIssuer: {
        // Use an existing cert-manager issuer
        //
        // Default: `false`
        withEnabled(enabled): { tls+: { certManager+: { existingIssuer+: { enabled: enabled } } } },
        // Kind of the existing cert-manager issuer
        //
        // Default: `"Issuer"`
        withKind(kind): { tls+: { certManager+: { existingIssuer+: { kind: kind } } } },
        // Name of the existing cert-manager issuer
        //
        // Default: `"my-issuer"`
        withName(name): { tls+: { certManager+: { existingIssuer+: { name: name } } } },
      },
      // Automatically add the cert-manager.io/inject-ca-from annotation to the APIService resource. See https://cert-manager.io/docs/concepts/ca-injector
      //
      // Default: `true`
      withAddInjectorAnnotations(addInjectorAnnotations): { tls+: { certManager+: { addInjectorAnnotations: addInjectorAnnotations } } },
      // Add extra annotations to the Certificate resource
      withAnnotations(annotations): { tls+: { certManager+: { annotations: annotations } } },
      // Add extra annotations to the Certificate resource
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { tls+: { certManager+: { annotations+: annotations } } },
      // Set the requested duration (i.e. lifetime) of the Certificate. See https://cert-manager.io/docs/reference/api-docs/#cert-manager.io/v1.CertificateSpec
      //
      // Default: `""`
      withDuration(duration): { tls+: { certManager+: { duration: duration } } },
      withExistingIssuer(existingIssuer): { tls+: { certManager+: { existingIssuer: existingIssuer } } },
      // **Note:** This function merges passed data with existing values
      withExistingIssuerMixin(existingIssuer): { tls+: { certManager+: { existingIssuer+: existingIssuer } } },
      // Add extra labels to the Certificate resource
      withLabels(labels): { tls+: { certManager+: { labels: labels } } },
      // Add extra labels to the Certificate resource
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { tls+: { certManager+: { labels+: labels } } },
      // How long before the currently issued certificate’s expiry cert-manager should renew the certificate. See https://cert-manager.io/docs/reference/api-docs/#cert-manager.io/v1.CertificateSpec
      //
      // Default: `""`
      withRenewBefore(renewBefore): { tls+: { certManager+: { renewBefore: renewBefore } } },
    },
    existingSecret: {
      // Use helm lookup function to provision `apiService.caBundle`
      //
      // Default: `true`
      withLookup(lookup): { tls+: { existingSecret+: { lookup: lookup } } },
      // Name of the existing Secret to use for TLS
      //
      // Default: `""`
      withName(name): { tls+: { existingSecret+: { name: name } } },
    },
    helm: {
      // Cert validity duration in days
      //
      // Default: `365`
      withCertDurationDays(certDurationDays): { tls+: { helm+: { certDurationDays: certDurationDays } } },
      // Use helm lookup function to reuse Secret created in previous helm install
      //
      // Default: `true`
      withLookup(lookup): { tls+: { helm+: { lookup: lookup } } },
    },
    withCertManager(certManager): { tls+: { certManager: certManager } },
    // **Note:** This function merges passed data with existing values
    withCertManagerMixin(certManager): { tls+: { certManager+: certManager } },
    // Kubernetes cluster domain. Used to configure Subject Alt Names for the certificate
    //
    // Default: `"cluster.local"`
    withClusterDomain(clusterDomain): { tls+: { clusterDomain: clusterDomain } },
    withExistingSecret(existingSecret): { tls+: { existingSecret: existingSecret } },
    // **Note:** This function merges passed data with existing values
    withExistingSecretMixin(existingSecret): { tls+: { existingSecret+: existingSecret } },
    withHelm(helm): { tls+: { helm: helm } },
    // **Note:** This function merges passed data with existing values
    withHelmMixin(helm): { tls+: { helm+: helm } },
    // Set the TLS method to use. Supported values:
    //
    // Default: `"metrics-server"`
    withType(type): { tls+: { type: type } },
  },
  tmpVolume: {
    withEmptyDir(emptyDir): { tmpVolume+: { emptyDir: emptyDir } },
    // **Note:** This function merges passed data with existing values
    withEmptyDirMixin(emptyDir): { tmpVolume+: { emptyDir+: emptyDir } },
  },
  withAddonResizer(addonResizer): { addonResizer: addonResizer },
  // **Note:** This function merges passed data with existing values
  withAddonResizerMixin(addonResizer): { addonResizer+: addonResizer },
  withAffinity(affinity): { affinity: affinity },
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  withApiService(apiService): { apiService: apiService },
  // **Note:** This function merges passed data with existing values
  withApiServiceMixin(apiService): { apiService+: apiService },
  withArgs(args): { args: if std.isArray(v=args) then args else [args] },
  // **Note:** This function appends passed data to existing values
  withArgsMixin(args): { args+: if std.isArray(v=args) then args else [args] },
  withCommonLabels(commonLabels): { commonLabels: commonLabels },
  // **Note:** This function merges passed data with existing values
  withCommonLabelsMixin(commonLabels): { commonLabels+: commonLabels },
  // Default: `10250`
  withContainerPort(containerPort): { containerPort: containerPort },
  withDefaultArgs(defaultArgs): { defaultArgs: if std.isArray(v=defaultArgs) then defaultArgs else [defaultArgs] },
  // **Note:** This function appends passed data to existing values
  withDefaultArgsMixin(defaultArgs): { defaultArgs+: if std.isArray(v=defaultArgs) then defaultArgs else [defaultArgs] },
  // Annotations to add to the deployment
  withDeploymentAnnotations(deploymentAnnotations): { deploymentAnnotations: deploymentAnnotations },
  // Annotations to add to the deployment
  //
  // **Note:** This function merges passed data with existing values
  withDeploymentAnnotationsMixin(deploymentAnnotations): { deploymentAnnotations+: deploymentAnnotations },
  withDnsConfig(dnsConfig): { dnsConfig: dnsConfig },
  // **Note:** This function merges passed data with existing values
  withDnsConfigMixin(dnsConfig): { dnsConfig+: dnsConfig },
  withExtraVolumeMounts(extraVolumeMounts): { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // **Note:** This function appends passed data to existing values
  withExtraVolumeMountsMixin(extraVolumeMounts): { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  withExtraVolumes(extraVolumes): { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // **Note:** This function appends passed data to existing values
  withExtraVolumesMixin(extraVolumes): { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withHostNetwork(hostNetwork): { hostNetwork: hostNetwork },
  // **Note:** This function merges passed data with existing values
  withHostNetworkMixin(hostNetwork): { hostNetwork+: hostNetwork },
  withHostUsers(hostUsers): { hostUsers: hostUsers },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  withImagePullSecrets(imagePullSecrets): { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // **Note:** This function appends passed data to existing values
  withImagePullSecretsMixin(imagePullSecrets): { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  withLivenessProbe(livenessProbe): { livenessProbe: livenessProbe },
  // **Note:** This function merges passed data with existing values
  withLivenessProbeMixin(livenessProbe): { livenessProbe+: livenessProbe },
  withMetrics(metrics): { metrics: metrics },
  // **Note:** This function merges passed data with existing values
  withMetricsMixin(metrics): { metrics+: metrics },
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // Default: `""`
  withNamespaceOverride(namespaceOverride): { namespaceOverride: namespaceOverride },
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  withPodDisruptionBudget(podDisruptionBudget): { podDisruptionBudget: podDisruptionBudget },
  // **Note:** This function merges passed data with existing values
  withPodDisruptionBudgetMixin(podDisruptionBudget): { podDisruptionBudget+: podDisruptionBudget },
  withPodLabels(podLabels): { podLabels: podLabels },
  // **Note:** This function merges passed data with existing values
  withPodLabelsMixin(podLabels): { podLabels+: podLabels },
  withPodSecurityContext(podSecurityContext): { podSecurityContext: podSecurityContext },
  // **Note:** This function merges passed data with existing values
  withPodSecurityContextMixin(podSecurityContext): { podSecurityContext+: podSecurityContext },
  // Default: `"system-cluster-critical"`
  withPriorityClassName(priorityClassName): { priorityClassName: priorityClassName },
  withRbac(rbac): { rbac: rbac },
  // **Note:** This function merges passed data with existing values
  withRbacMixin(rbac): { rbac+: rbac },
  withReadinessProbe(readinessProbe): { readinessProbe: readinessProbe },
  // **Note:** This function merges passed data with existing values
  withReadinessProbeMixin(readinessProbe): { readinessProbe+: readinessProbe },
  // Default: `1`
  withReplicas(replicas): { replicas: replicas },
  // See https://github.com/kubernetes-sigs/metrics-server#scaling
  withResources(resources): { resources: resources },
  // See https://github.com/kubernetes-sigs/metrics-server#scaling
  //
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  withRevisionHistoryLimit(revisionHistoryLimit): { revisionHistoryLimit: revisionHistoryLimit },
  // Default: `""`
  withSchedulerName(schedulerName): { schedulerName: schedulerName },
  withSecurityContext(securityContext): { securityContext: securityContext },
  // **Note:** This function merges passed data with existing values
  withSecurityContextMixin(securityContext): { securityContext+: securityContext },
  withService(service): { service: service },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  withServiceMonitor(serviceMonitor): { serviceMonitor: serviceMonitor },
  // **Note:** This function merges passed data with existing values
  withServiceMonitorMixin(serviceMonitor): { serviceMonitor+: serviceMonitor },
  withTls(tls): { tls: tls },
  // **Note:** This function merges passed data with existing values
  withTlsMixin(tls): { tls+: tls },
  withTmpVolume(tmpVolume): { tmpVolume: tmpVolume },
  // **Note:** This function merges passed data with existing values
  withTmpVolumeMixin(tmpVolume): { tmpVolume+: tmpVolume },
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  withTopologySpreadConstraints(topologySpreadConstraints): { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // **Note:** This function appends passed data to existing values
  withTopologySpreadConstraintsMixin(topologySpreadConstraints): { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  withUpdateStrategy(updateStrategy): { updateStrategy: updateStrategy },
  // **Note:** This function merges passed data with existing values
  withUpdateStrategyMixin(updateStrategy): { updateStrategy+: updateStrategy },
}
