From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Request to Added temp-throttle package
Date: Sat, 27 Apr 2024 05:19:03 +0000
Message-ID: <307074.rc1581734461@nixpkgs.nixlore.dev>
In-Reply-To: <307074.patch.880ad2fa4858@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev> <307074.patch.880ad2fa4858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074#discussion_r1581734461
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/package.nix b/pkgs/by-name/te/package.nix
> @@ -0,0 +1,27 @@
> +{ lib, stdenv,  pkgs ? import <nixpkgs> {} }:

Don't import `<nixpkgs>` and don't bring `pkgs`. Use `fetchFromGithub` directly.
```suggestion
{ lib, stdenv, fetchFromGithub }:
```
