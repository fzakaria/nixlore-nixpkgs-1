From: "decromo" <decromo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gf: unstable-2023-08-09 -> 0-unstable-2024-08-21; include extensions and add plugin support
Date: Wed, 20 Nov 2024 15:14:45 +0000
Message-ID: <357435.rc1850500233@nixpkgs.nixlore.dev>
In-Reply-To: <357435.rc1849639165@nixpkgs.nixlore.dev>
References: <357435@nixpkgs.nixlore.dev> <357435.rc1849639165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357435#discussion_r1850500233
X-GitHub-Login: decromo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gf/gf/package.nix b/pkgs/by-name/gf/gf/package.nix
> @@ -1,45 +1,58 @@
> [...]
> +  extraFlags ? "",
> +  pluginsFile ? null,
>  }:
>  
>  stdenv.mkDerivation {
>    pname = "gf";
> -  version = "unstable-2023-08-09";
> +  version = "unstable-2024-08-21";

Done
