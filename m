From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: fix cross compiling
Date: Tue, 11 Jun 2024 02:46:02 +0000
Message-ID: <318935.rc1634094177@nixpkgs.nixlore.dev>
In-Reply-To: <318935.patch.2c52c936f752@nixpkgs.nixlore.dev>
References: <318935@nixpkgs.nixlore.dev> <318935.patch.2c52c936f752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318935#discussion_r1634094177
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
> @@ -32,6 +32,7 @@ let
>        meson
>        ninja
>        pkg-config
> +      llvmPackages.llvm

I don't know why llvm is required for all packages. Maybe just adding this item for libnixt would be sufficient?
