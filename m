From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluespec: 2024.01 -> 2024.07
Date: Mon, 21 Oct 2024 01:56:16 +0000
Message-ID: <349833.rc1808012469@nixpkgs.nixlore.dev>
In-Reply-To: <349833.rc1807937248@nixpkgs.nixlore.dev>
References: <349833@nixpkgs.nixlore.dev> <349833.rc1807937248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349833#discussion_r1808012469
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14319,7 +14319,7 @@ with pkgs;
>      inherit (python3Packages) filecheck;
>    };
>  
> -  bluespec = callPackage ../development/compilers/bluespec {
> +  bluespec = callPackage ../by-name/bl/bluespec/package.nix {
>      gmp-static = gmp.override { withStatic = true; };
>    };

I just checked -- the override isn't needed, but we can make that a separate PR too.
