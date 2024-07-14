From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rust: make pkgsCross.wasi32.rustPlatform.buildRustPackage work
Date: Sun, 14 Jul 2024 14:55:02 +0000
Message-ID: <323161.rc1677151197@nixpkgs.nixlore.dev>
In-Reply-To: <323161.patch.4cba6c3a5b56@nixpkgs.nixlore.dev>
References: <323161@nixpkgs.nixlore.dev> <323161.patch.4cba6c3a5b56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323161#discussion_r1677151197
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -19,6 +19,7 @@
>  , fastCross
>  , lndir
>  , makeWrapper
> +, runCommandLocal

No longer used.
