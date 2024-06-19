From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kluctl: 2.22.1 -> 2.25.0
Date: Wed, 19 Jun 2024 21:01:34 +0000
Message-ID: <280260.rc1646685770@nixpkgs.nixlore.dev>
In-Reply-To: <280260.patch.8ab84eeae31d@nixpkgs.nixlore.dev>
References: <280260@nixpkgs.nixlore.dev> <280260.patch.8ab84eeae31d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280260#discussion_r1646685770
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kluctl/default.nix b/pkgs/applications/networking/cluster/kluctl/default.nix
> @@ -1,32 +1,41 @@
> -{ lib, stdenv, buildGoModule, fetchFromGitHub, testers, kluctl }:
> +{ lib, pkgs, stdenv, buildGoModule, fetchFromGitHub, testers, makeWrapper, kluctl }:

```suggestion
{ lib, buildGoModule, fetchFromGitHub, testers, makeWrapper, python3, kluctl }:
```
