From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Tue, 30 Jul 2024 20:44:15 +0000
Message-ID: <324693.rc1697562230@nixpkgs.nixlore.dev>
In-Reply-To: <324693.rc1697463308@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev> <324693.rc1697463308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1697562230
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic.nix b/pkgs/applications/virtualization/xen/generic.nix
> @@ -1,265 +1,696 @@
> [...]
> +  ocamlPackages,
> +  openssl,
> +  perl,
> +  python311Packages,
> +  xz,
> +  yajl,
> +  zlib,
> +  zstd,

Thanks! Removed unused dependencies.
