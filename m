From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: switch instances of lib.teams.*.members to the new meta.teams attribute
Date: Thu, 24 Apr 2025 02:54:57 +0000
Message-ID: <400458.c2826145535@nixpkgs.nixlore.dev>
In-Reply-To: <400458@nixpkgs.nixlore.dev>
References: <400458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400458#issuecomment-2826145535
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the first diff from `json-diff`
```diff
 {
   calligra-25.04.0: [
     ...
     ...
+    "Ilya Fedin"
+    "Ilya K."
+    "Luna Nova"
+    "Matt Moriarity"
+    "Nick Cao"
     ...
+    "Sandro Jäckel"
+    "Thomas Tuegel"
   ]
   check-pkg-config-R: [
     ...
-    "Masanori Ogino"
-    "Mauricio Collares"
-    "Michael Raskin"
-    "Timo Kaufmann"
   ]
   check-pkg-config-geos: [
-    "Augustin Trancart"
-    "Ivan Mincik"
-    "Niklas Hambüchen"
-    "Nikolas Ovaskainen"
-    "Nikolay Korotkiy"
-    "Victor Engmark"
-    "Will Cohen"
   ]
   check-pkg-config-libnotify: [
-    "Bobby Rong"
-    "Daniel Șerbănescu"
-    "Jan Tojnar"
-    "Tor Hedin Brønner"
   ]
   check-pkg-config-libpq: [
-    "Austin Seipp"
-    "Maximilian Bosch"
-    "Wolfgang Walther"
   ]
   check-pkg-config-openssl: [
     ...
-    "Ulrik Strid"
   ]
   check-pkg-config-pango: [
-    "Bobby Rong"
-    "Daniel Șerbănescu"
-    "Jan Tojnar"
     ...
-    "Tor Hedin Brønner"
   ]
   check-pkg-config-poppler-glib: [
-    "Jan Tojnar"
     ...
   ]
   check-pkg-config-postgresql: [
-    "Austin Seipp"
-    "Maximilian Bosch"
-    "Wolfgang Walther"
   ]
   check-pkg-config-python3: [
-    "Martin Weinelt"
-    "Tomoya Otabi"
   ]
   clang-tools-12.0.1: [
+    "Alyssa Ross"
+    "Jason O'Conal"
+    "John Ericson"
+    "Lukas Epple"
     ...
+    "Rahul Butani"
+    "Tristan Ross"
+    "Will Dietz"
   ]
   clang-tools-13.0.1: [
+    "Alyssa Ross"
+    "Jason O'Conal"
+    "John Ericson"
+    "Lukas Epple"
     ...
+    "Rahul Butani"
+    "Tristan Ross"
+    "Will Dietz"
   ]
   clang-tools-14.0.6: [
+    "Alyssa Ross"
+    "Jason O'Conal"
+    "John Ericson"
+    "Lukas Epple"
     ...
+    "Rahul Butani"
+    "Tristan Ross"
+    "Will Dietz"
   ]
   clang-tools-15.0.7: [
+    "Alyssa Ross"
+    "Jason O'Conal"
+    "John Ericson"
+    "Lukas Epple"
     ...
+    "Rahul Butani"
+    "Tristan Ross"
+    "Will Dietz"
   ]
   clang-tools-16.0.6: [
+    "Alyssa Ross"
+    "Jason O'Conal"
+    "John Ericson"
+    "Lukas Epple"
     ...
+    "Rahul Butani"
+    "Tristan Ross"
+    "Will Dietz"
   ]
   clang-tools-17.0.6: [
+    "Alyssa Ross"
+    "Jason O'Conal"
+    "John Ericson"
+    "Lukas Epple"
     ...
+    "Rahul Butani"
+    "Tristan Ross"
+    "Will Dietz"
   ]
   clang-tools-18.0.0-4182046534deb851753f0d962146e5176f648893: [
+    "Alyssa Ross"
+    "Jason O'Conal"
+    "John Ericson"
+    "Lukas Epple"
     ...
+    "Rahul Butani"
+    "Tristan Ross"
+    "Will Dietz"
   ]
   clang-tools-18.1.8: [
+    "Alyssa Ross"
+    "Jason O'Conal"
+    "John Ericson"
+    "Lukas Epple"
     ...
+    "Rahul Butani"
+    "Tristan Ross"
+    "Will Dietz"
   ]
   clang-tools-19.1.7: [
+    "Alyssa Ross"
+    "Jason O'Conal"
+    "John Ericson"
+    "Lukas Epple"
     ...
+    "Rahul Butani"
+    "Tristan Ross"
+    "Will Dietz"
   ]
   clang-tools-20.1.3: [
+    "Alyssa Ross"
+    "Jason O'Conal"
+    "John Ericson"
+    "Lukas Epple"
     ...
+    "Rahul Butani"
+    "Tristan Ross"
+    "Will Dietz"
   ]
   gp2c-0.0.14: [
     ...
-    "Masanori Ogino"
-    "Mauricio Collares"
-    "Michael Raskin"
-    "Timo Kaufmann"
   ]
   kup-0.10.0: [
+    "Ilya Fedin"
+    "Ilya K."
+    "Luna Nova"
+    "Matt Moriarity"
+    "Nick Cao"
     ...
+    "Sandro Jäckel"
+    "Thomas Tuegel"
   ]
   libwacom-surface-2.15.0: [
+    "Jan Tojnar"
     ...
   ]
   linux-lqx-6.14.1: [
+    "Alyssa Ross"
+    "Ilya K."
     ...
     ...
+    "Maximilian Bosch"
     ...
+    "Tim Steinbach"
+    "Tredwell"
   ]
   linux-xanmod-6.12.23: [
+    "Alyssa Ross"
     ...
     ...
     ...
+    "Ilya K."
     ...
+    "Maximilian Bosch"
+    "Tim Steinbach"
+    "Tredwell"
     ...
   ]
   linux-xanmod-6.13.11: [
+    "Alyssa Ross"
     ...
     ...
     ...
+    "Ilya K."
     ...
+    "Maximilian Bosch"
+    "Tim Steinbach"
+    "Tredwell"
     ...
   ]
   linux-zen-6.14.1: [
+    "Alyssa Ross"
+    "Ilya K."
     ...
     ...
+    "Maximilian Bosch"
     ...
+    "Tim Steinbach"
+    "Tredwell"
   ]
   poppler-data-0.4.12: [
-    "Jan Tojnar"
     ...
   ]
   python3.12-acat-1.0.0b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-account-0.2.5: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-acrquery-1.0.1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-acrtransfer-1.1.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-ad-0.1.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-aem-0.3.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-ai-examples-0.2.5: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-aks-preview-13.0.0b8: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-akshybrid-0.1.2: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-alb-2.0.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-alertsmanagement-1.0.0b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-amg-2.5.5: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-amlfs-1.0.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-apic-extension-1.2.0b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-appservice-kube-0.1.10: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-arcgateway-1.0.0b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-astronomer-1.0.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-authV2-0.1.3: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-automanage-0.1.2: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-automation-1.0.0b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-azure-firewall-1.2.2: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-azure-monitor-query-1.4.1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-azurelargeinstance-1.0.0b4: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-azurestackhci-0.2.9: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-baremetal-infrastructure-3.0.0b2: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-bastion-1.4.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-billing-benefits-0.1.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-blueprint-0.3.2: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-change-analysis-0.1.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-cli-translator-0.3.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-confidentialledger-1.0.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-confluent-0.6.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-connectedmachine-1.1.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-connectedvmware-1.2.1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-cosmosdb-preview-1.2.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-costmanagement-1.0.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-csvmware-0.3.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-custom-providers-0.2.1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-customlocation-0.1.3: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-databox-1.1.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-databricks-1.1.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-datadog-0.1.1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-datafactory-1.0.3: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-datamigration-1.0.0b4: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-dataprotection-1.5.5: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-datashare-0.2.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-deploy-to-azure-0.2.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-desktopvirtualization-1.0.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-dev-spaces-1.0.6: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-devcenter-6.2.3: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-diskpool-0.2.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-dms-preview-0.15.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-dnc-0.2.1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-dns-resolver-1.0.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-durabletask-1.0.0b3: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-dynatrace-1.1.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-edgeorder-0.1.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-edgezones-1.0.0b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-elastic-1.0.0b3: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-elastic-san-1.2.0b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-eventgrid-1.0.0b2: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-express-route-cross-connection-1.0.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-firmwareanalysis-1.0.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-fleet-1.4.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-fluid-relay-0.1.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-footprint-1.0.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-front-door-1.2.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-fzf-1.0.2: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-gallery-service-artifact-1.0.0b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-graphservices-1.0.0b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-guestconfig-0.1.1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-hack-0.4.3: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-hardware-security-modules-0.2.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-hdinsightonaks-1.0.0b3: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-healthbot-0.1.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-healthcareapis-1.0.1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-hpc-cache-0.1.5: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-image-copy-extension-1.0.1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-image-gallery-0.1.3: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-import-export-1.0.0b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-informatica-1.0.0b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-init-0.1.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-internet-analyzer-1.0.0b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-ip-group-0.1.2: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-k8s-extension-1.6.3: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-k8s-runtime-1.0.4: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-kusto-0.5.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-libclang-19.1.7: [
+    "Alyssa Ross"
+    "Jason O'Conal"
+    "John Ericson"
+    "Lukas Epple"
+    "Rahul Butani"
+    "Tristan Ross"
+    "Will Dietz"
   ]
   python3.12-log-analytics-1.0.0b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-log-analytics-solution-1.0.1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-logic-1.1.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-maintenance-1.7.0b2: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-managedccfs-0.2.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-managednetworkfabric-7.1.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-managementpartner-1.0.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-mcc-1.0.0b2: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-mdp-1.0.1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-microsoft-fabric-1.0.0b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-mixed-reality-0.0.5: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-mobile-network-1.0.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-monitor-control-service-1.2.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-monitor-pipeline-group-1.0.0b2: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-multicloud-connector-1.0.1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-neon-1.0.0b2: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-network-analytics-1.0.0b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-networkcloud-3.0.0b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-new-relic-1.0.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-next-0.1.3: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-nginx-2.0.0b8: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-notification-hub-1.0.0a1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-nsp-1.0.0b3: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-offazure-0.1.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-oracle-database-1.0.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-orbital-0.1.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-palo-alto-networks-1.1.1b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-peering-1.0.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-playwright-cli-extension-1.0.0b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-portal-1.0.0b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-powerbidedicated-1.0.0b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-providerhub-1.0.0b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-purview-0.1.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-quantum-1.0.0b4: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-qumulo-2.0.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-quota-1.0.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-redisenterprise-1.2.1b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-reservation-0.3.1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-resource-graph-2.1.1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-resource-mover-1.0.0b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-sap-hana-0.6.5: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-scenario-guide-0.1.1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-scheduled-query-1.0.0b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-scvmm-1.1.2: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-self-help-0.4.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-sentinel-0.2.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-site-recovery-1.0.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-spring-1.26.1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-spring-cloud-3.1.8: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-stack-hci-1.1.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-stack-hci-vm-1.6.5: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-standbypool-1.0.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-staticwebapp-1.0.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-storage-actions-1.0.0b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-storage-blob-preview-1.0.0b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-storage-mover-1.1.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-storagesync-1.0.1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-stream-analytics-1.0.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-subscription-1.0.0b2: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-support-2.0.1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-terraform-1.0.0b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-timeseriesinsights-1.0.0b1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-traffic-collector-1.0.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-trustedsigning-1.0.0b2: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-virtual-network-manager-1.3.1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-virtual-network-tap-1.0.0b2: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-virtual-wan-1.0.1: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-vmware-7.1.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-webapp-0.4.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.12-workloads-1.1.0: [
     ...
-    "Ulrik Strid"
   ]
   python3.13-azure-monitor-query-1.4.1: [
     ...
-    "Ulrik Strid"
   ]
   python3.13-libclang-19.1.7: [
+    "Alyssa Ross"
+    "Jason O'Conal"
+    "John Ericson"
+    "Lukas Epple"
+    "Rahul Butani"
+    "Tristan Ross"
+    "Will Dietz"
   ]
   wallpaper-engine-kde-plugin-0.5.5-unstable-2024-11-03: [
+    "Ilya Fedin"
+    "Ilya K."
+    "Luna Nova"
+    "Matt Moriarity"
+    "Nick Cao"
+    "Sandro Jäckel"
     ...
+    "Thomas Tuegel"
   ]
 }
```
Most of the diff is from `lib.teams.stridtech`. I have no idea why that team exists, considering it's composed of a single member.
