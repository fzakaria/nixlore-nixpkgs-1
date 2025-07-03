From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] util-linux, kubernetes, k3s: drop util-linux.withPatches
Date: Thu, 03 Jul 2025 12:25:53 +0000
Message-ID: <421985.rc2182655641@nixpkgs.nixlore.dev>
In-Reply-To: <421985.rc2182261630@nixpkgs.nixlore.dev>
References: <421985@nixpkgs.nixlore.dev> <421985.rc2182261630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421985#discussion_r2182655641
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
> @@ -336,10 +336,7 @@ in
>            [
>              gitMinimal
>              openssh
> -            # TODO (#409339): remove this patch. We had to add it to avoid a mass rebuild
> -            # for the 25.05 release. Once the staging cycle referenced in the above PR completes,
> -            # switch back to plain util-linux.
> -            util-linux.withPatches
> +            util-linuxMinimal

IIRC minimal works last time I checked.
