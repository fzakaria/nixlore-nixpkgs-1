From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Fri, 06 Sep 2024 09:27:12 +0000
Message-ID: <279011.rc1746808742@nixpkgs.nixlore.dev>
In-Reply-To: <279011.patch.0e639f2cc077@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.patch.0e639f2cc077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1746808742
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3719,6 +3719,12 @@ with pkgs;
>  
>    gams = callPackage ../tools/misc/gams (config.gams or {});
>  
> +  gancio = callPackage ../by-name/ga/gancio/package.nix { nodejs = nodejs_22; };

What's the reasoning for this? I noticed that gancio also builds with our default `nodejs`. And upstream just requires `>=14`.
