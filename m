From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scsh: 0.7pre -> unstable-2024-03-10
Date: Tue, 12 Mar 2024 12:55:20 +0000
Message-ID: <294889.rc1521416316@nixpkgs.nixlore.dev>
In-Reply-To: <294889.patch.707cbe03d1b9@nixpkgs.nixlore.dev>
References: <294889@nixpkgs.nixlore.dev> <294889.patch.707cbe03d1b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294889#discussion_r1521416316
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/scsh/default.nix b/pkgs/development/interpreters/scsh/default.nix
> @@ -1,30 +1,23 @@
> -{ lib, stdenv, fetchFromGitHub, autoreconfHook, scheme48, fetchpatch }:
> +{ lib, stdenv, fetchFromGitHub, autoreconfHook, scheme48, unstableGitUpdater }:
>  
>  stdenv.mkDerivation {
>    pname = "scsh";
> -  version = "0.7pre";
> +  version = "unstable-2024-03-09";

```suggestion
  version = "0.7-unstable-2024-03-09";
```
