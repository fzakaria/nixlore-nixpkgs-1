From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grocy: 4.0.3 -> 4.2.0, build from sources
Date: Wed, 17 Apr 2024 08:06:31 +0000
Message-ID: <296686.rc1568407937@nixpkgs.nixlore.dev>
In-Reply-To: <296686.patch.d6c7fa914e08@nixpkgs.nixlore.dev>
References: <296686@nixpkgs.nixlore.dev> <296686.patch.d6c7fa914e08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296686#discussion_r1568407937
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/grocy/default.nix b/pkgs/servers/grocy/default.nix
> @@ -1,40 +1,72 @@
> -{ lib, stdenv, fetchurl, unzip, nixosTests }:
> +{ lib
> +, stdenv

nit: Unused binding `stdenv`
```suggestion

```
