From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/labeler.yml: add automatic labeling for more topics
Date: Wed, 06 Nov 2024 18:50:05 +0000
Message-ID: <354060.rc1831550099@nixpkgs.nixlore.dev>
In-Reply-To: <354060.rc1831455386@nixpkgs.nixlore.dev>
References: <354060@nixpkgs.nixlore.dev> <354060.rc1831455386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354060#discussion_r1831550099
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/labeler.yml b/.github/labeler.yml
> @@ -118,6 +185,25 @@
> [...]
>          - pkgs/top-level/release-haskell.nix
>  
> +"6.topic: java":
> +  - any:
> +    - changed-files:
> +      - any-glob-to-any-file:
> +        - nixos/modules/programs/java.nix
> +        - pkgs/development/compilers/openjdk/**/*

also `pkgs/development/compilers/zulu` and `pkgs/development/compilers/temurin-bin`
