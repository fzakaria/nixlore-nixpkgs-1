From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] `pkgs/by-name`: Enable gradual migration checks and add `run-local.sh`
Date: Thu, 21 Dec 2023 22:11:58 +0000
Message-ID: <274591.rc1434552697@nixpkgs.nixlore.dev>
In-Reply-To: <274591.rc1434415794@nixpkgs.nixlore.dev>
References: <274591@nixpkgs.nixlore.dev> <274591.rc1434415794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274591#discussion_r1434552697
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
> @@ -112,12 +112,11 @@ There's some limitations as to which packages can be defined using this structur
> [...]
> -The tool can be run locally using
> +You can locally emulate the CI check using
>  
> -```bash
> -nix-build -A tests.nixpkgs-check-by-name
> -result/bin/nixpkgs-check-by-name .
>  ```
> +$ ./pkgs/test/nixpkgs-check-by-name/scripts/run-local.sh master

Now introduced `maintainers/scripts/check-by-name.sh` as a symlink in https://github.com/NixOS/nixpkgs/pull/274591/commits/c106c49923fa7cf656ea464b59f74ef623966e82
