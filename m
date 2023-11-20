From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osl: fix build, 1.12.13.0 -> 1.12.14.0
Date: Mon, 20 Nov 2023 09:57:09 +0000
Message-ID: <268670.rc1398937352@nixpkgs.nixlore.dev>
In-Reply-To: <268670.patch.96e3dd4aa1de@nixpkgs.nixlore.dev>
References: <268670@nixpkgs.nixlore.dev> <268670.patch.96e3dd4aa1de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268670#discussion_r1398937352
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/osl/default.nix b/pkgs/development/compilers/osl/default.nix
> @@ -52,15 +52,15 @@ in stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [
>      bison
> -    clang
> +    clang_15

not going going to block this PR, is there an upstream issue/PR to track clang 16 support ?
