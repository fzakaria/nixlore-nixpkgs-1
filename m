From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openjdk24: init at 24+36
Date: Wed, 30 Apr 2025 22:48:52 +0000
Message-ID: <397129.rc2069605839@nixpkgs.nixlore.dev>
In-Reply-To: <397129.patch.62ae237a56f8@nixpkgs.nixlore.dev>
References: <397129@nixpkgs.nixlore.dev> <397129.patch.62ae237a56f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397129#discussion_r2069605839
X-GitHub-Login: Infinidoge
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

Nitpick: Should generally avoid unnecessary space changes such as this. Was this changed by running `nixfmt`?
