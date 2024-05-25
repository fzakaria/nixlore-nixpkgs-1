From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: documentation updates
Date: Sat, 25 May 2024 02:50:14 +0000
Message-ID: <314395.rc1614284047@nixpkgs.nixlore.dev>
In-Reply-To: <314395.patch.fb6d337506f9@nixpkgs.nixlore.dev>
References: <314395@nixpkgs.nixlore.dev> <314395.patch.fb6d337506f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314395#discussion_r1614284047
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/README.md b/pkgs/applications/networking/cluster/k3s/README.md
> @@ -1,114 +1,26 @@
> [...]
>  
> -K3s is built on top of K8s, and typically provides a similar release cadence and support window (simply by cherry-picking over k8s patches). As such, we assume k3s's support lifecycle is identical to upstream K8s.
> +* [ZFS Snapshot Support](docs/examples/ZFS.md)
> +* [Nvidia Support](docs/examples/NVIDIA.md)
> +* [Storage Examples](docs/examples/STORAGE.md)
>  
> -This is documented upstream [here](https://kubernetes.io/releases/patch-releases/#support-period).
> +## Cluster Maintenance and Troubleshooting

```suggestion
## [Cluster Maintenance and Troubleshooting](docs/CLUSTER_UPKEEP.md)
```
