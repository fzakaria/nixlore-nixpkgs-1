From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: documentation updates
Date: Thu, 06 Jun 2024 12:39:11 +0000
Message-ID: <314395.rc1629462627@nixpkgs.nixlore.dev>
In-Reply-To: <314395.patch.fb6d337506f9@nixpkgs.nixlore.dev>
References: <314395@nixpkgs.nixlore.dev> <314395.patch.fb6d337506f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314395#discussion_r1629462627
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/docs/VERSIONING.md b/pkgs/applications/networking/cluster/k3s/docs/VERSIONING.md
> @@ -0,0 +1,46 @@
> [...]
> +Within nixpkgs, we strive to maintain a valid "upgrade path" that does not run
> +afoul of the upstream version skew policy.
> +
> +## Patch Release Support Lifecycle
> +
> +K3s is built on top of K8s and typically provides a similar release cadence and support window (simply by cherry-picking over k8s patches). As such, we assume k3s's support lifecycle is identical to upstream K8s. The upstream K8s release and support lifecycle is documented [here](https://kubernetes.io/releases/patch-releases/#support-period).
> +
> +In short, a new Kubernetes version is released roughly every 4 months and each release is supported for a little over 1 year.

I think a link to https://endoflife.date/kubernetes in this section would be helpful!
