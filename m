From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiftool: add missing dependencies
Date: Thu, 30 Oct 2025 18:41:21 +0000
Message-ID: <368911.rc2479159593@nixpkgs.nixlore.dev>
In-Reply-To: <368911.rc2478920180@nixpkgs.nixlore.dev>
References: <368911@nixpkgs.nixlore.dev> <368911.rc2478920180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368911#discussion_r2479159593
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/IOCompressBrotli/default.nix b/pkgs/development/perl-modules/IOCompressBrotli/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = with perlPackages; [
> +    FileSlurper
> +    GetoptLong
> +  ];
> +
> +  env.NIX_CFLAGS_COMPILE = "-I${brotli.dev}/include";

Fixed
