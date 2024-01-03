From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Wed, 03 Jan 2024 13:34:53 +0000
Message-ID: <278454.rc1440459226@nixpkgs.nixlore.dev>
In-Reply-To: <278454.r1801983666@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.r1801983666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1440459226
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/mealie/default.nix b/pkgs/servers/web-apps/mealie/default.nix
> @@ -0,0 +1,123 @@
> +{ python310, python310Packages, fetchFromGitHub, mkYarnPackage, lib, ...}: let

Use the non-versioned `python3` please:

Also it is customary to put `lib` as the first argument, usually ASCII-betical attributes after that, and no `...` in packages:

```suggestion
{ lib, fetchFromGitHub, mkYarnPackage, python3, python3Packages }: let
```
