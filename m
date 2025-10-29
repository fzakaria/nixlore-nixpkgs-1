From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiftool: add missing dependencies
Date: Wed, 29 Oct 2025 20:02:34 +0000
Message-ID: <368911.rc2475203597@nixpkgs.nixlore.dev>
In-Reply-To: <368911.rc2305320951@nixpkgs.nixlore.dev>
References: <368911@nixpkgs.nixlore.dev> <368911.rc2305320951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368911#discussion_r2475203597
X-GitHub-Login: anthonyroussel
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

Removed ExtUtilsPkgConfig from dependencies.
