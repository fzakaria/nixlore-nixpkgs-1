From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gex: refactor
Date: Sun, 08 Sep 2024 08:48:37 +0000
Message-ID: <339540.rc1749143374@nixpkgs.nixlore.dev>
In-Reply-To: <339540.rc1746069116@nixpkgs.nixlore.dev>
References: <339540@nixpkgs.nixlore.dev> <339540.rc1746069116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339540#discussion_r1749143374
X-GitHub-Login: Bot-wxt1221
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

https://github.com/Piturnah/gex/commit/f88aef530ab08e5a1c4bfed42f620f70f0bb9854
