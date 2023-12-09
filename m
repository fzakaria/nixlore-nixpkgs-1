From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyenv: 2.3.32 -> 2.3.34
Date: Sat, 09 Dec 2023 05:30:20 +0000
Message-ID: <273043.rc1421267296@nixpkgs.nixlore.dev>
In-Reply-To: <273043.patch.2472a9b7e517@nixpkgs.nixlore.dev>
References: <273043@nixpkgs.nixlore.dev> <273043.patch.2472a9b7e517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273043#discussion_r1421267296
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pyenv/default.nix b/pkgs/development/tools/pyenv/default.nix
> @@ -6,13 +6,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "pyenv";
> -  version = "2.3.32";
> +  version = "2.3.34";

We should probably merge:
- https://github.com/NixOS/nixpkgs/pull/272965
Instead of this PR.
