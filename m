From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure-cli: 2.61.0 -> 2.62.0
Date: Tue, 09 Jul 2024 15:23:25 +0000
Message-ID: <325772.c2218010709@nixpkgs.nixlore.dev>
In-Reply-To: <325772@nixpkgs.nixlore.dev>
References: <325772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325772#issuecomment-2218010709
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the upgrade. I have an interest in this package.  But I don't fully understand it.

I wonder why dependencies are locked in such way. I have looked into these dependencies and many of them are outdated and nixpkgs has a newer version of it. Albeit with small differences in requirements (which should be corrected still).
If some dependencies are commented, it builds, but then I don't know if something has broken.

The list of locked dependencies I found to be unnecessary are:

- azure-keyvault-keys
- azure-mgmt-applicationinsights
- azure-mgmt-batch
- azure-mgmt-botservice
- azure-mgmt-compute
- azure-mgmt-core
- azure-mgmt-datalake-store
- azure-mgmt-dns
- azure-mgmt-eventhub
- azure-mgmt-extendedlocation
- azure-mgmt-iotcentral
- azure-mgmt-maps
- azure-mgmt-monitor
- azure-mgmt-netapp
- azure-mgmt-policyinsights
- azure-mgmt-privatedns
- azure-mgmt-recoveryservicesbackup
- azure-mgmt-redis
- azure-mgmt-search
- azure-mgmt-security
- azure-mgmt-servicefabric
- azure-mgmt-servicelinker
- azure-mgmt-storage
- azure-mgmt-trafficmanager
- azure-storage-common
- azure-synapse-accesscontrol
- azure-synapse-spark

But then, I wonder, if this locked for the sake of being locked?
If not, I believe these pins should be removed. And any error in dependency (like missing package) should be corrected.
