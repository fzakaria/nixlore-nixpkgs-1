From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightningstream: init at 0.4.3
Date: Mon, 03 Mar 2025 13:19:16 +0000
Message-ID: <385065.rc1977506254@nixpkgs.nixlore.dev>
In-Reply-To: <385065@nixpkgs.nixlore.dev>
References: <385065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385065#discussion_r1977506254
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightning/package.nix b/pkgs/by-name/li/lightning/package.nix
> @@ -1,10 +1,11 @@
> [...]
> +  libbfd,
>    libiberty,
> +  libopcodes,
> +  nix-update-script,
>    stdenv,
> -  libbfd,
>    zlib,
>  }:

Can you please sort those inputs according to their order of apparition in the derivation.
Only leave `lib` and `stdenv` at the top.
