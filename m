From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ma: init at version 11
Date: Wed, 19 Mar 2025 13:05:14 +0000
Message-ID: <391265.rc2003283486@nixpkgs.nixlore.dev>
In-Reply-To: <391265.patch.cb118bae7b2b@nixpkgs.nixlore.dev>
References: <391265@nixpkgs.nixlore.dev> <391265.patch.cb118bae7b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391265#discussion_r2003283486
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/ma/package.nix b/pkgs/by-name/ma/ma/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "ma";
> +  version = "11";
> +
> +  src = fetchurl {
> +    url = "http://call-with-current-continuation.org/ma/ma.tar.gz";

this is probably not a stable url. The hash will change when it updates, breaking builds/reproducibility
