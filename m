From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guymager: init at 0.8.13
Date: Thu, 04 Jan 2024 00:46:07 +0000
Message-ID: <278529.rc1441157623@nixpkgs.nixlore.dev>
In-Reply-To: <278529.patch.bceebe8702d0@nixpkgs.nixlore.dev>
References: <278529@nixpkgs.nixlore.dev> <278529.patch.bceebe8702d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278529#discussion_r1441157623
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guymager/package.nix b/pkgs/by-name/gu/guymager/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "guymager";
> +  version = "0.8.13";
> +
> +  src = fetchurl {
> +      url = "mirror://sourceforge/project/guymager/guymager/LatestSource/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";

1. Use only two spaces for indentation
2. do not use pname: https://github.com/NixOS/nixpkgs/issues/277994
