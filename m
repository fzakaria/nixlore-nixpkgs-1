From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gex: refactor
Date: Sat, 07 Sep 2024 16:50:55 +0000
Message-ID: <339540.rc1748670659@nixpkgs.nixlore.dev>
In-Reply-To: <339540.rc1746069116@nixpkgs.nixlore.dev>
References: <339540@nixpkgs.nixlore.dev> <339540.rc1746069116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339540#discussion_r1748670659
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gex/package.nix b/pkgs/by-name/ge/gex/package.nix
> @@ -29,9 +32,6 @@ rustPlatform.buildRustPackage rec {
>        darwin.apple_sdk.frameworks.Security
>      ];
>  
> -  # force the libgit2-sys crate to use the system libgit2 library
> -  LIBGIT2_NO_VENDOR = 1;

It seems to support our libgit2 in HEAD — could we just backport the patch that updated git2?
