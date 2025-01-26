From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: 20.0.0-git-2024-12-17 -> 20.0.0-git-2025-01-25
Date: Sun, 26 Jan 2025 14:45:18 +0000
Message-ID: <376724.rc1929791978@nixpkgs.nixlore.dev>
In-Reply-To: <376724.rc1929780103@nixpkgs.nixlore.dev>
References: <376724@nixpkgs.nixlore.dev> <376724.rc1929780103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376724#discussion_r1929791978
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -589,7 +588,14 @@ let
>              ];
>              stripLen = 1;
>              hash = "sha256-1NKej08R9SPlbDY/5b0OKUsHjX07i9brR84yXiPwi7E=";
> -          });
> +          })
> +          ++ lib.optionals (lib.versionOlder metadata.release_version "20") [

Done.
