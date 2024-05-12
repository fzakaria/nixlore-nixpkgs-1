From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parinfer-rust-emacs: init at 0.4.6
Date: Sun, 12 May 2024 11:29:43 +0000
Message-ID: <310468.rc1597617665@nixpkgs.nixlore.dev>
In-Reply-To: <310468.r2051356827@nixpkgs.nixlore.dev>
References: <310468@nixpkgs.nixlore.dev> <310468.r2051356827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310468#discussion_r1597617665
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19297,6 +19297,8 @@ with pkgs;
>  
>    parinfer-rust = callPackage ../development/tools/parinfer-rust { };
>  
> +  parinfer-rust-emacs = callPackage ./../by-name/pa/parinfer-rust-emacs/package.nix { };
> +

Delete this.

https://github.com/NixOS/nixpkgs/actions/runs/9025977267/job/24802558828?pr=310468

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md
