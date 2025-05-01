From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openjdk24: init at 24+36
Date: Thu, 01 May 2025 08:35:36 +0000
Message-ID: <397129.rc2069991749@nixpkgs.nixlore.dev>
In-Reply-To: <397129.rc2069605839@nixpkgs.nixlore.dev>
References: <397129@nixpkgs.nixlore.dev> <397129.rc2069605839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397129#discussion_r2069991749
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -58,35 +59,36 @@
> [...]
>        "17" = temurin-bin-17.__spliced.buildBuild or temurin-bin-17;
>        "21" = temurin-bin-21.__spliced.buildBuild or temurin-bin-21;
>        "23" = temurin-bin-23.__spliced.buildBuild or temurin-bin-23;
> +      "24" = temurin-bin-24.__spliced.buildBuild or temurin-bin-24;
>      }
>      .${featureVersion},
>  }:
> -

I have no idea how it slipped through, but I'll change that. Thanks!
