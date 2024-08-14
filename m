From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvc: fix build
Date: Wed, 14 Aug 2024 10:00:31 +0000
Message-ID: <334588.rc1716650826@nixpkgs.nixlore.dev>
In-Reply-To: <334588.patch.a93c62a08d88@nixpkgs.nixlore.dev>
References: <334588@nixpkgs.nixlore.dev> <334588.patch.a93c62a08d88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334588#discussion_r1716650826
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dvc/default.nix b/pkgs/development/python-modules/dvc/default.nix
> @@ -66,7 +66,7 @@ buildPythonPackage rec {
>      owner = "iterative";
>      repo = "dvc";
>      rev = "refs/tags/${version}";
> -    hash = "sha256-tC1Uv0EQZc0G4Eub98c/0mOp+haQPiQFGErQiRK0Gcw=";
> +    hash = "sha256-5akMXeHpj7LXhUGxpKLgp4p9WDhRcRRfisILsS1f9kM=";

In the meantime the upstream hash change within 48 h, see #334588. The issue was gone for almost a year.
