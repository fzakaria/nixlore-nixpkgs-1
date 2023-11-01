From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watchdogd: init at 4.0; add module
Date: Wed, 01 Nov 2023 03:27:16 +0000
Message-ID: <264552.rc1378356796@nixpkgs.nixlore.dev>
In-Reply-To: <264552.patch.13203a721647@nixpkgs.nixlore.dev>
References: <264552@nixpkgs.nixlore.dev> <264552.patch.13203a721647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264552#discussion_r1378356796
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/watchdogd/package.nix b/pkgs/by-name/wa/watchdogd/package.nix
> @@ -0,0 +1,24 @@
> +{ lib, stdenv, fetchFromGitHub, pkg-config, autoreconfHook, libite, libuev
> +, libconfuse }:

This is just a suggestion, but I think it would be nice if these arguments were laid out with newlines in between them. It makes it a lot easier to review with a cleaner diff, if anything were to be added or removed.

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, pkg-config
, autoreconfHook
, libite
, libuev
, libconfuse
}:
```
