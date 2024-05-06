From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ideamaker: init at 4.3.3
Date: Mon, 06 May 2024 12:47:28 +0000
Message-ID: <309130.rc1590968079@nixpkgs.nixlore.dev>
In-Reply-To: <309130.r2040703275@nixpkgs.nixlore.dev>
References: <309130@nixpkgs.nixlore.dev> <309130.r2040703275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309130#discussion_r1590968079
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ideamaker/default.nix b/pkgs/applications/misc/ideamaker/default.nix
> @@ -0,0 +1,138 @@
> [...]
> +, makeDesktopItem
> +, openssl_1_1
> +, qtbase
> +, qtserialport
> +, quazip
> +, shared-mime-info
> +, wrapQtAppsHook
> +}:

```suggestion
{
  stdenv,
  autoPatchelfHook,
  curl,
  dpkg,
  fetchurl,
  fetchzip,
  lib,
  libcork,
  libGLU,
  makeDesktopItem,
  openssl_1_1,
  qtbase,
  qtserialport,
  quazip,
  shared-mime-info,
  wrapQtAppsHook,
}:
```
