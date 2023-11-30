From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cp-p: init
Date: Thu, 30 Nov 2023 20:05:20 +0000
Message-ID: <269005.rc1411204538@nixpkgs.nixlore.dev>
In-Reply-To: <269005.patch.d85a01103e57@nixpkgs.nixlore.dev>
References: <269005@nixpkgs.nixlore.dev> <269005.patch.d85a01103e57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269005#discussion_r1411204538
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cp-p/package.nix b/pkgs/by-name/cp/cp-p/package.nix
> @@ -0,0 +1,25 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub }:

```suggestion
, fetchFromGitHub 
}:
```
