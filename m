From: "wattmto" <wattmto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macskk: init at 1.4.1
Date: Sun, 12 Jan 2025 02:44:27 +0000
Message-ID: <355636.rc1912350841@nixpkgs.nixlore.dev>
In-Reply-To: <355636.rc1912347259@nixpkgs.nixlore.dev>
References: <355636@nixpkgs.nixlore.dev> <355636.rc1912347259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355636#discussion_r1912350841
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macskk/package.nix b/pkgs/by-name/ma/macskk/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "macskk";
> +  version = "1.4.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/mtgto/macSKK/releases/download/${finalAttrs.version}/macSKK-${finalAttrs.version}.dmg";
> +    sha256 = "sha256-lLIFVGwt3VDsXRRGczY5VeqUyUgkX+G9tB3SGrO0voM=";

Done.
