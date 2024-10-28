From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-intro-and-ref: init at 0.0-unstable-2024-08-31
Date: Mon, 28 Oct 2024 09:40:18 +0000
Message-ID: <349765.rc1818720341@nixpkgs.nixlore.dev>
In-Reply-To: <349765.patch.4a78c0e98245@nixpkgs.nixlore.dev>
References: <349765@nixpkgs.nixlore.dev> <349765.patch.4a78c0e98245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349765#discussion_r1818720341
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c-/c-intro-and-ref/package.nix b/pkgs/by-name/c-/c-intro-and-ref/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +let
> +  rev = "c65c03ca794b37247fbd4c13c23f315a95809eaa";
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "c-intro-and-ref";
> +  version = "0.0";
> +
> +  src = fetchurl {

`fetchzip` is better than `fetchurl`, see https://discourse.nixos.org/t/fetchzip-or-fetchurl-which-should-i-use/36572/2
