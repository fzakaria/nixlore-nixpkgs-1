From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/labeler.yml: add more paths to Java
Date: Sat, 23 Nov 2024 18:14:59 +0000
Message-ID: <358523.rc1855243647@nixpkgs.nixlore.dev>
In-Reply-To: <358523.patch.2342cc1a4062@nixpkgs.nixlore.dev>
References: <358523@nixpkgs.nixlore.dev> <358523.patch.2342cc1a4062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358523#discussion_r1855243647
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/labeler.yml b/.github/labeler.yml
> @@ -176,13 +176,27 @@
> [...]
>      - changed-files:
>        - any-glob-to-any-file:
> -        - nixos/modules/programs/java.nix
> +        # Distributions
>          - pkgs/development/compilers/graalvm/**/*
>          - pkgs/development/compilers/openjdk/**/*
>          - pkgs/development/compilers/temurin-bin/**/*
>          - pkgs/development/compilers/zulu/**/*

```suggestion
        - pkgs/development/compilers/adoptopenjdk-icedtea-web/**/*
        - pkgs/development/compilers/corretto/**/*
        - pkgs/development/compilers/graalvm/**/*
        - pkgs/development/compilers/openjdk/**/*
        - pkgs/development/compilers/semeru-bin/**/*
        - pkgs/development/compilers/temurin-bin/**/*
        - pkgs/development/compilers/zulu/**/*
```
Unless there is a reason to not include these.
