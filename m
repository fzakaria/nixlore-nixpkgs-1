From: "damccull" <damccull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Filebot: replace libmediainfo with working version
Date: Sat, 28 Sep 2024 19:54:07 +0000
Message-ID: <345071.rc1779745383@nixpkgs.nixlore.dev>
In-Reply-To: <345071.rc1779664597@nixpkgs.nixlore.dev>
References: <345071@nixpkgs.nixlore.dev> <345071.rc1779664597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345071#discussion_r1779745383
X-GitHub-Login: damccull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filebot/package.nix b/pkgs/by-name/fi/filebot/package.nix
> @@ -36,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [
>      makeWrapper
>      autoPatchelfHook
> +    zenity

Filebot has a configuration to enable zenity as the file browser and is the current recommended way according to the author rednoah@discord. I added it so it can be used but I am not yet sure how to enable it by default.

As in other comments, it seems I probably put this in the wrong place.

Edit: After further looking, I added this as a test and meant to delete it. It doesn't belong in this place.
