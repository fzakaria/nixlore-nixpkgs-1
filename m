From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osl: fix build, 1.12.13.0 -> 1.12.14.0
Date: Mon, 20 Nov 2023 09:56:10 +0000
Message-ID: <268670.rc1398936020@nixpkgs.nixlore.dev>
In-Reply-To: <268670.patch.96e3dd4aa1de@nixpkgs.nixlore.dev>
References: <268670@nixpkgs.nixlore.dev> <268670.patch.96e3dd4aa1de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268670#discussion_r1398936020
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/osl/default.nix b/pkgs/development/compilers/osl/default.nix
> @@ -2,13 +2,13 @@
>  , lib
>  , fetchFromGitHub
>  , cmake
> -, clang
> -, libclang
> +, clang_15

https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults

its preferred to override in all-packages
