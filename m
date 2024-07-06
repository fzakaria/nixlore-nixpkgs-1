From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github: add flutter label, fix llvm/clang label
Date: Sat, 06 Jul 2024 10:14:08 +0000
Message-ID: <324963.rc1667343617@nixpkgs.nixlore.dev>
In-Reply-To: <324963.patch.f7c332411452@nixpkgs.nixlore.dev>
References: <324963@nixpkgs.nixlore.dev> <324963.patch.f7c332411452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324963#discussion_r1667343617
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/labeler.yml b/.github/labeler.yml
> @@ -74,6 +74,13 @@
> [...]
>          - nixos/modules/config/nix-flakes.nix
>  
> +"6.topic: flutter":
> +  - any:
> +    - changed-files:
> +      - any-glob-to-any-file:
> +        - pkgs/build-support/flutter/*.nix
> +        - pkgs/development/compilers/flutter/**/*.nix

(So ​​why are we restricting nix here? Maybe there are only nix files now, but not necessarily in the future?)
