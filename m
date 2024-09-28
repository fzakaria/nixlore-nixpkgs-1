From: "damccull" <damccull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Filebot: replace libmediainfo with working version
Date: Sat, 28 Sep 2024 21:10:03 +0000
Message-ID: <345071.rc1779756426@nixpkgs.nixlore.dev>
In-Reply-To: <345071.rc1779664693@nixpkgs.nixlore.dev>
References: <345071@nixpkgs.nixlore.dev> <345071.rc1779664693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345071#discussion_r1779756426
X-GitHub-Login: damccull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filebot/package.nix b/pkgs/by-name/fi/filebot/package.nix
> @@ -45,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
>      curlWithGnuTls
>      libmms
>      glib
> +    zenity

Looking back at this, I saw that libmediainfo is here which (I know it's a lib) is a depdendency of the program, so I assumed this is where an executable that needs to exist on the path should be as well. Perhaps the path is where, instead. I shall remove this.
