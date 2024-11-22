From: "boldikoller" <boldikoller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbvisualizer: init at 24.2.4
Date: Fri, 22 Nov 2024 16:24:15 +0000
Message-ID: <344225.rc1854221077@nixpkgs.nixlore.dev>
In-Reply-To: <344225.rc1852970288@nixpkgs.nixlore.dev>
References: <344225@nixpkgs.nixlore.dev> <344225.rc1852970288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344225#discussion_r1854221077
X-GitHub-Login: boldikoller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbvisualizer/package.nix b/pkgs/by-name/db/dbvisualizer/package.nix
> @@ -0,0 +1,73 @@
> +{
> +  lib,
> +  copyDesktopItems,
> +  fetchurl,
> +  makeDesktopItem,
> +  makeWrapper,
> +  stdenv,
> +  temurin-jre-bin-17,

Otherwise, seems to run just fine with `openjdk17`.
