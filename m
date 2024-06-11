From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: fix cross compiling
Date: Tue, 11 Jun 2024 17:23:03 +0000
Message-ID: <318935.rc1635241047@nixpkgs.nixlore.dev>
In-Reply-To: <318935.rc1635131605@nixpkgs.nixlore.dev>
References: <318935@nixpkgs.nixlore.dev> <318935.rc1635131605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318935#discussion_r1635241047
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
> @@ -129,6 +129,13 @@ in
>          boost182
>        ];
>  
> +      nativeBuildInputs = [
> +        meson
> +        ninja
> +        pkg-config
> +        llvmPackages.llvm

OK, i am clearly not understanding the best way to do this. I will leave it to y'all
