From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] difftastic: 0.62.0 -> 0.63.0 and modernize
Date: Tue, 11 Feb 2025 19:46:19 +0000
Message-ID: <381237.rc1951495664@nixpkgs.nixlore.dev>
In-Reply-To: <381237.patch.146f02f7fb86@nixpkgs.nixlore.dev>
References: <381237@nixpkgs.nixlore.dev> <381237.patch.146f02f7fb86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381237#discussion_r1951495664
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/difftastic/package.nix b/pkgs/by-name/di/difftastic/package.nix
> @@ -5,50 +5,37 @@
> [...]
> -    rev = version;
> -    hash = "sha256-AAnlopJTb+tjkACISK9OC0k59BDt+8michzt37P1lL8=";
> +    tag = version;
> +    hash = "sha256-BxWCSkSeDyiiGBY2u0ahPrIhYq2lbujoPPtZGq/OkI0=";
>    };
>  
> -  cargoLock = {
> -    lockFile = ./Cargo.lock;

Please also delete the `Cargo.lock` file
