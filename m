From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: documentation updates
Date: Tue, 28 May 2024 22:46:17 +0000
Message-ID: <314395.rc1617967323@nixpkgs.nixlore.dev>
In-Reply-To: <314395.patch.fb6d337506f9@nixpkgs.nixlore.dev>
References: <314395@nixpkgs.nixlore.dev> <314395.patch.fb6d337506f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314395#discussion_r1617967323
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/README.md b/pkgs/applications/networking/cluster/k3s/README.md
> @@ -1,114 +1,21 @@
> [...]
> +* [Nvidia GPU Passthru](docs/examples/NVIDIA.md)
> +* [Storage Examples](docs/examples/STORAGE.md)
>  
> -K3s is built on top of K8s, and typically provides a similar release cadence and support window (simply by cherry-picking over k8s patches). As such, we assume k3s's support lifecycle is identical to upstream K8s.
> +## Cluster Maintenance and Troubleshooting
>  
> -This is documented upstream [here](https://kubernetes.io/releases/patch-releases/#support-period).
> +* [Cluster Upkeep](docs/CLUSTER_UPKEEP.md).

```suggestion
* [Cluster Upkeep](docs/CLUSTER_UPKEEP.md)
```
