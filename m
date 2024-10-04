From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gup: 0.9.1 -> 0.9.2
Date: Fri, 04 Oct 2024 21:59:50 +0000
Message-ID: <336413.rc1788373595@nixpkgs.nixlore.dev>
In-Reply-To: <336413.rc1787671191@nixpkgs.nixlore.dev>
References: <336413@nixpkgs.nixlore.dev> <336413.rc1787671191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336413#discussion_r1788373595
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gup/default.nix b/pkgs/development/tools/build-managers/gup/default.nix
> @@ -1,12 +1,12 @@
> [...]
> -  version = "0.9.1";
> +  version = "0.9.2";
>    src = fetchFromGitHub {
> +    hash = "sha256-bV5HauM0xmRI/9Pxp1cYLPLA8PbFvPER2y4mAMmgchs=";
>      owner = "timbertson";
>      repo = "gup";
>      rev = "version-${version}";
> -    sha256 = "1wfw46b647rkalwds6547ylzy353b3xlklhcl2xjgj2gihvi30mx";

This moved because I [updated to an SRI hash](https://github.com/NixOS/nixpkgs/pull/336413#discussion_r1740267651), and the update script orders attributes alphabetically (`sha256` -> `hash`). It won't need to change ordering again in the future.
