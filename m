From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotatogram-desktop: fix build on Darwin and version
Date: Tue, 29 Oct 2024 03:35:26 +0000
Message-ID: <351995.rc1820037038@nixpkgs.nixlore.dev>
In-Reply-To: <351995.rc1820035522@nixpkgs.nixlore.dev>
References: <351995@nixpkgs.nixlore.dev> <351995.rc1820035522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351995#discussion_r1820037038
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
> @@ -58,6 +58,7 @@ stdenv.mkDerivation rec {
>    patches = [
>      ./macos.patch
>      ./macos-opengl.patch
> +    ./macos-qt5.patch

No. Nor I guess any of upstreams really need it as they build macOS builds with Qt 6.2.
