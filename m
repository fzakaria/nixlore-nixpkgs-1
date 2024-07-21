From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Sun, 21 Jul 2024 23:22:56 +0000
Message-ID: <324693.rc1685831657@nixpkgs.nixlore.dev>
In-Reply-To: <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev> <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1685831657
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/patches.nix b/pkgs/applications/virtualization/xen/patches.nix
> @@ -0,0 +1,63 @@
> [...]
> +  #
> +  # "QUBES_libxl-fix-all-issues" = qubesPatch {
> +  #   name = "1000-libxl-fix-all-issues";
> +  #   tag = "4.20.0-1";
> +  #   hash = "sha256-0000000000000000000000000000000000000000000000000000";
> +  # };
> +
> +  # Build reproducibility patches for Xen 4.17.4, but works on 4.18.2.

Agreed. Added to staging.
