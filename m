From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotatogram-desktop: fix build on Darwin and version
Date: Tue, 29 Oct 2024 03:32:28 +0000
Message-ID: <351995.rc1820035522@nixpkgs.nixlore.dev>
In-Reply-To: <351995.patch.6e267d9ce476@nixpkgs.nixlore.dev>
References: <351995@nixpkgs.nixlore.dev> <351995.patch.6e267d9ce476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351995#discussion_r1820035522
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
> @@ -58,6 +58,7 @@ stdenv.mkDerivation rec {
>    patches = [
>      ./macos.patch
>      ./macos-opengl.patch
> +    ./macos-qt5.patch

Are there upstream commits/pr for this?
