From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github: add flutter label, fix llvm/clang label
Date: Sat, 06 Jul 2024 11:44:36 +0000
Message-ID: <324963.rc1667354252@nixpkgs.nixlore.dev>
In-Reply-To: <324963.rc1667343617@nixpkgs.nixlore.dev>
References: <324963@nixpkgs.nixlore.dev> <324963.rc1667343617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324963#discussion_r1667354252
X-GitHub-Login: RossComputerGuy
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

Yeah, only 1
