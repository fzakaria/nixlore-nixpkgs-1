From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: documentation updates
Date: Sat, 25 May 2024 03:05:43 +0000
Message-ID: <314395.rc1614292156@nixpkgs.nixlore.dev>
In-Reply-To: <314395.rc1614284399@nixpkgs.nixlore.dev>
References: <314395@nixpkgs.nixlore.dev> <314395.rc1614284399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314395#discussion_r1614292156
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/README.md b/pkgs/applications/networking/cluster/k3s/README.md
> @@ -1,114 +1,26 @@
> [...]
> +* [Nvidia Support](docs/examples/NVIDIA.md)
> +* [Storage Examples](docs/examples/STORAGE.md)
>  
> -This is documented upstream [here](https://kubernetes.io/releases/patch-releases/#support-period).
> +## Cluster Maintenance and Troubleshooting
>  
> -In short, a new Kubernetes version is released roughly every 4 months, and each release is supported for a little over 1 year.
> +For cluster maintenance and troubleshooting information, please check out [docs/CLUSTER_UPKEEP.md](docs/CLUSTER_UPKEEP.md).

Based on previous comments on comments as headers, thought would be then to just change this to something like: 

```
* [Cluster Upkeep](docs/CLUSTER_UPKEEP.md)
```
