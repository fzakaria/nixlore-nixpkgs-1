From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/labeler.yml: add automatic labeling for more topics
Date: Wed, 06 Nov 2024 17:32:25 +0000
Message-ID: <354060.rc1831455386@nixpkgs.nixlore.dev>
In-Reply-To: <354060.patch.1cd7975c3b87@nixpkgs.nixlore.dev>
References: <354060@nixpkgs.nixlore.dev> <354060.patch.1cd7975c3b87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354060#discussion_r1831455386
X-GitHub-Login: FliegendeWurst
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

```suggestion
        - pkgs/development/compilers/graalvm/**/*
        - pkgs/development/compilers/openjdk/**/*
```
