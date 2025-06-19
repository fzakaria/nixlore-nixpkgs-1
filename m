From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.134.0 -> 1.135.0
Date: Thu, 19 Jun 2025 01:59:25 +0000
Message-ID: <417977.rc2155877241@nixpkgs.nixlore.dev>
In-Reply-To: <417977.patch.d2bb43f6c969@nixpkgs.nixlore.dev>
References: <417977@nixpkgs.nixlore.dev> <417977.patch.d2bb43f6c969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417977#discussion_r2155877241
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -39,62 +39,24 @@ let
> [...]
> +            hash = "sha256-jemGZkWmN1x2+ZzJ5cLp3MoXO0oDKjtZTmZS9Be/TDw=";
>            };
>            vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
>          }
>        );
>    };
>  
> -  esbuild_0_25 = buildPackages.esbuild.override {

What is the rational behind the removal of this esbuild logic. Did they bump their esbuild version?
