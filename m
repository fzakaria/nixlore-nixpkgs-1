From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usque: init at 1.4.1
Date: Wed, 16 Apr 2025 05:49:41 +0000
Message-ID: <399064.rc2046126396@nixpkgs.nixlore.dev>
In-Reply-To: <399064.rc2046105081@nixpkgs.nixlore.dev>
References: <399064@nixpkgs.nixlore.dev> <399064.rc2046105081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399064#discussion_r2046126396
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usque/package.nix b/pkgs/by-name/us/usque/package.nix
> @@ -0,0 +1,31 @@
> +{
> +  fetchFromGitHub,
> +  buildGoModule,
> +  lib,
> +}:
> +buildGoModule rec {

Do you know of any specific benefit and/or guidelines for using `finalAttrs` over `rec`?
