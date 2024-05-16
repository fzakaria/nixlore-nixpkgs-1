From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Ghidra extensions
Date: Thu, 16 May 2024 21:06:33 +0000
Message-ID: <310343.rc1604041395@nixpkgs.nixlore.dev>
In-Reply-To: <310343.rc1604011494@nixpkgs.nixlore.dev>
References: <310343@nixpkgs.nixlore.dev> <310343.rc1604011494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310343#discussion_r1604041395
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build-extension.nix b/pkgs/tools/security/ghidra/build-extension.nix
> @@ -0,0 +1,78 @@
> +{ lib
> +, stdenv
> +, unzip
> +, jdk
> +, gradle
> +, ghidra

yes, if we use `.override` the ones we put through passthru with the same finalPackage arg as we used for callPackage, that should just fix it, i believe?
