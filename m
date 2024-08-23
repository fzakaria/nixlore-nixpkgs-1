From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spasm-ng: 2020-08-03 -> 2022-07-03
Date: Fri, 23 Aug 2024 00:39:54 +0000
Message-ID: <332844.rc1728076100@nixpkgs.nixlore.dev>
In-Reply-To: <332844.patch.ecd4a41e6906@nixpkgs.nixlore.dev>
References: <332844@nixpkgs.nixlore.dev> <332844.patch.ecd4a41e6906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332844#discussion_r1728076100
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/spasm-ng/default.nix b/pkgs/development/compilers/spasm-ng/default.nix
> @@ -1,25 +1,30 @@
> -{ lib, stdenv, fetchFromGitHub, gcc, gmp, openssl, zlib }:
> +{ lib, stdenv, fetchFromGitHub, makeWrapper, gmp, openssl, zlib }:

```suggestion
{ lib, stdenv, fetchFromGitHub, gcc, makeWrapper, gmp, openssl, zlib }:
```
