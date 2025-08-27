From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiftool: add missing dependencies
Date: Wed, 27 Aug 2025 21:20:23 +0000
Message-ID: <368911.rc2305320951@nixpkgs.nixlore.dev>
In-Reply-To: <368911.patch.698994055936@nixpkgs.nixlore.dev>
References: <368911@nixpkgs.nixlore.dev> <368911.patch.698994055936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368911#discussion_r2305320951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/IOCompressBrotli/default.nix b/pkgs/development/perl-modules/IOCompressBrotli/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [
> +    brotli
> +    perlPackages.FileSlurper
> +    perlPackages.ExtUtilsPkgConfig

Can we somehow remove the runtime dependency on ExtUtilsPkgConfig ?
