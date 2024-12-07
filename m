From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 0.43.0 -> 0.43.5
Date: Sat, 07 Dec 2024 05:54:40 +0000
Message-ID: <360159.rc1874334729@nixpkgs.nixlore.dev>
In-Reply-To: <360159.rc1865064414@nixpkgs.nixlore.dev>
References: <360159@nixpkgs.nixlore.dev> <360159.rc1865064414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360159#discussion_r1874334729
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -8,11 +8,11 @@
>  }:
>  let
>    pname = "cursor";
> -  version = "0.43.0";
> +  version = "0.43.5";
>    appKey = "230313mzl4w4u92";
>    src = fetchurl {
> -    url = "https://download.todesktop.com/230313mzl4w4u92/cursor-0.43.0-build-24112423a8e6ct7-x86_64.AppImage";

It was entered as a recommended change (delete the URL plus some text). The person who keeps the "ready to merge" tags up to date sees this as "it's not ready yet"). 

Another way to solve this would have been to mark this comment as resolved.
