From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xmake: 2.9.4 -> 2.9.5
Date: Thu, 26 Sep 2024 02:26:55 +0000
Message-ID: <343185.rc1776219316@nixpkgs.nixlore.dev>
In-Reply-To: <343185.rc1768012648@nixpkgs.nixlore.dev>
References: <343185@nixpkgs.nixlore.dev> <343185.rc1768012648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343185#discussion_r1776219316
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/xmake/default.nix b/pkgs/development/tools/build-managers/xmake/default.nix
> @@ -1,48 +1,30 @@
> [...]
> -, tbox
> -, xmake-core-sv
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  CoreServices,
> +  ...

Still a issue, there should be no useless input parameters
