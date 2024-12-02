From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 0.43.0 -> 0.43.5
Date: Mon, 02 Dec 2024 00:03:59 +0000
Message-ID: <360159.rc1865064414@nixpkgs.nixlore.dev>
In-Reply-To: <360159.patch.4fb075dea741@nixpkgs.nixlore.dev>
References: <360159@nixpkgs.nixlore.dev> <360159.patch.4fb075dea741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360159#discussion_r1865064414
X-GitHub-Login: LunNova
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

Could mirror to web.archive.org and add that URL too so if this dies the derivation still works, since it seems they don't stick around forever.
