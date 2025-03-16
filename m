From: "paaradiso" <paaradiso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discord: add option to enable autoscrolling
Date: Sun, 16 Mar 2025 01:57:40 +0000
Message-ID: <390166.rc1997459069@nixpkgs.nixlore.dev>
In-Reply-To: <390166.rc1997230846@nixpkgs.nixlore.dev>
References: <390166@nixpkgs.nixlore.dev> <390166.rc1997230846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390166#discussion_r1997459069
X-GitHub-Login: paaradiso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
> @@ -211,7 +209,9 @@ stdenv.mkDerivation rec {
>  
>    desktopItem = makeDesktopItem {
>      name = pname;
> -    exec = binaryName;
> +    exec =

you're right, i moved it from `makeDesktopItem` to `wrapProgramShell`. i hope this is better :)
