From: "Harbiinger" <Harbiinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankama-launcher: 3.12.26 -> 3.12.27
Date: Mon, 09 Dec 2024 21:45:20 +0000
Message-ID: <363713.rc1876806160@nixpkgs.nixlore.dev>
In-Reply-To: <363713.rc1876804719@nixpkgs.nixlore.dev>
References: <363713@nixpkgs.nixlore.dev> <363713.rc1876804719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363713#discussion_r1876806160
X-GitHub-Login: Harbiinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ankama-launcher/package.nix b/pkgs/by-name/an/ankama-launcher/package.nix
> @@ -48,9 +48,6 @@ appimageTools.wrapType2 {
>      description = "Ankama Launcher";
>      longDescription = ''
>        Ankama Launcher is a portal that allows you to access Ankama's video games, VOD animations, webtoons, and livestreams, as well as download updates, stay up to date with the latest news, and chat with your friends.
> -
> -      If you encounter a `wine` error while running *Dofus*, delete or rename the `cinematics/` directory:
> -      - Go to the directory where you installed the game and run: `mv content/gfx/cinematics content/gfx/cinematics_DISABLE`

It was only with Dofus 2. I've put a note at the end of the pr's description
