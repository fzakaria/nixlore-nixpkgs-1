From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _86Box: bring roms together
Date: Thu, 21 Mar 2024 08:04:19 +0000
Message-ID: <288072.rc1533394386@nixpkgs.nixlore.dev>
In-Reply-To: <288072.patch.f27f53853313@nixpkgs.nixlore.dev>
References: <288072@nixpkgs.nixlore.dev> <288072.patch.f27f53853313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288072#discussion_r1533394386
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
> @@ -48,14 +49,26 @@ stdenv.mkDerivation rec {
> [...]
>      install -Dm644 -t $out/share/applications $src/src/unix/assets/net.86box.86Box.desktop
>  
>      for size in 48 64 72 96 128 192 256 512; do
>        install -Dm644 -t $out/share/icons/hicolor/"$size"x"$size"/apps \
>          $src/src/unix/assets/"$size"x"$size"/net.86box.86Box.png
>      done;
> -  '';
> +  '');

Unnecessary here - see [this comment](https://github.com/NixOS/nixpkgs/pull/288072/files#r1486462166)
