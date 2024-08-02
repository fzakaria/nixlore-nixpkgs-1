From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switcheroo: add missing imagemagick dependency
Date: Fri, 02 Aug 2024 07:54:01 +0000
Message-ID: <331334.rc1701450822@nixpkgs.nixlore.dev>
In-Reply-To: <331334.rc1701166136@nixpkgs.nixlore.dev>
References: <331334@nixpkgs.nixlore.dev> <331334.rc1701166136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331334#discussion_r1701450822
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switcheroo/package.nix b/pkgs/by-name/sw/switcheroo/package.nix
> @@ -48,11 +49,18 @@ stdenv.mkDerivation (finalAttrs: {
>    buildInputs = [
>      glib
>      gtk4
> +    imagemagick

No, thanks, I have removed it
