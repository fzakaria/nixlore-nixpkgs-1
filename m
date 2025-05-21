From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {k3s,nixos/kubernetes}: use util-linux.withPatches
Date: Wed, 21 May 2025 09:18:12 +0000
Message-ID: <409332.rc2099794973@nixpkgs.nixlore.dev>
In-Reply-To: <409332.rc2099776802@nixpkgs.nixlore.dev>
References: <409332@nixpkgs.nixlore.dev> <409332.rc2099776802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409332#discussion_r2099794973
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
> @@ -336,7 +336,10 @@ in
>            [
>              gitMinimal
>              openssh
> -            util-linux
> +            # TODO (#409339): remove this patch. We had to add it to avoid a mass rebuild

I just made that tracking issue to keep track of all the PRs where we changed something and some cleanup will be required (including the staging cycle): #409339

Technically that TODO was for a closed PR.
