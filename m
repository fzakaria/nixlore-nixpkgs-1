From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Wed, 10 Jul 2024 19:14:01 +0000
Message-ID: <324693.rc1672816397@nixpkgs.nixlore.dev>
In-Reply-To: <324693.rc1672733662@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev> <324693.rc1672733662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1672816397
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/4.18/4.18.nix b/pkgs/applications/virtualization/xen/4.18/4.18.nix
> @@ -0,0 +1,194 @@
> [...]
> +  ...
> +}@args:
> +
> +assert withInternalSeaBIOS -> !withSeaBIOS;
> +assert withInternalOVMF -> !withOVMF;
> +assert withInternalIPXE -> !withIPXE;
> +
> +with lib;

Removed on both `generic.nix` and `4.18.nix`.
