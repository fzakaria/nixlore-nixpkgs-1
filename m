From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xen: init guest-agent module
Date: Wed, 11 Sep 2024 07:17:55 +0000
Message-ID: <341129.rc1753356359@nixpkgs.nixlore.dev>
In-Reply-To: <341129.patch.12797f613455@nixpkgs.nixlore.dev>
References: <341129@nixpkgs.nixlore.dev> <341129.patch.12797f613455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341129#discussion_r1753356359
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-domU.nix b/nixos/modules/virtualisation/xen-domU.nix
> @@ -1,18 +1,90 @@
> [...]
> +      ];
> +      kernelModules = [
> +        "xen_wdt"
> +        "xen_balloon"
> +        "xen_fbfront"
> +        "drm_xen_front"
> +        "xen_kbdfront"
> +        "xen_tpmfront"

aren't these already in memory since they're included in the initrd?
