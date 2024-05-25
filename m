From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: documentation updates
Date: Sat, 25 May 2024 03:02:57 +0000
Message-ID: <314395.rc1614291020@nixpkgs.nixlore.dev>
In-Reply-To: <314395.rc1614281872@nixpkgs.nixlore.dev>
References: <314395@nixpkgs.nixlore.dev> <314395.rc1614281872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314395#discussion_r1614291020
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/README.md b/pkgs/applications/networking/cluster/k3s/README.md
> @@ -1,114 +1,26 @@
> [...]
> -afoul of the upstream version skew policy.
> +## Configuration Examples
>  
> -## Upstream release cadence and support
> +The following documents help deal with special use cases and real work examples for cluster setup.
>  
> -K3s is built on top of K8s, and typically provides a similar release cadence and support window (simply by cherry-picking over k8s patches). As such, we assume k3s's support lifecycle is identical to upstream K8s.
> +* [ZFS Snapshot Support](docs/examples/ZFS.md)

It was its own sub-section of the Wiki, quick copied to its own file. No qualms moving it into storage.
