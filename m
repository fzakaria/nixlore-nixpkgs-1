From: "boldikoller" <boldikoller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbvisualizer: init at 24.2.4
Date: Mon, 25 Nov 2024 15:55:32 +0000
Message-ID: <344225.rc1856862408@nixpkgs.nixlore.dev>
In-Reply-To: <344225.rc1852970288@nixpkgs.nixlore.dev>
References: <344225@nixpkgs.nixlore.dev> <344225.rc1852970288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344225#discussion_r1856862408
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

Alright then, in the name of uniformity I concede.

It would be nice if there was a way to only include the JRE, however. Maybe as an argument to the `openjdk` package in the future? As an override? Ultimately, it's not a big deal, but in this case it basically doubles the download size, which is suboptimal.
