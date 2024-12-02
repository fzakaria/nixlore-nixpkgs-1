From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 0.43.0 -> 0.43.5
Date: Mon, 02 Dec 2024 18:11:20 +0000
Message-ID: <360159.rc1866356502@nixpkgs.nixlore.dev>
In-Reply-To: <360159.rc1865064414@nixpkgs.nixlore.dev>
References: <360159@nixpkgs.nixlore.dev> <360159.rc1865064414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360159#discussion_r1866356502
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

The cursor team is setting up an archive of old builds for people to roll back to. I and several others made enough noise that they finally chose to do the right thing.
