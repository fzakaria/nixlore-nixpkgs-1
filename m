From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Fri, 06 Sep 2024 11:24:25 +0000
Message-ID: <279011.rc1746960049@nixpkgs.nixlore.dev>
In-Reply-To: <279011.rc1746808742@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.rc1746808742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1746960049
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3719,6 +3719,12 @@ with pkgs;
>  
>    gams = callPackage ../tools/misc/gams (config.gams or {});
>  
> +  gancio = callPackage ../by-name/ga/gancio/package.nix { nodejs = nodejs_22; };

When I first set this (8 month ago), gancio did not work with the default nodejs at the time. Probably not necessary anymore.
