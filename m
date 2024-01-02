From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gprename: init at 20230429
Date: Tue, 02 Jan 2024 02:19:57 +0000
Message-ID: <277935.rc1439122039@nixpkgs.nixlore.dev>
In-Reply-To: <277935.patch.934dd380bf23@nixpkgs.nixlore.dev>
References: <277935@nixpkgs.nixlore.dev> <277935.patch.934dd380bf23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277935#discussion_r1439122039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gprename/package.nix b/pkgs/by-name/gp/gprename/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  at-spi2-atk,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "gprename";
> +  version = "20230429";
> +
> +  src = fetchzip {
> +    url = "https://sourceforge.net/projects/gprename/files/gprename/${finalAttrs.version}/gprename-${finalAttrs.version}.zip";

This should use the mirror style link
