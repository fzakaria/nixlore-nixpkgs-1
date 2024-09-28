From: "damccull" <damccull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Filebot: replace libmediainfo with working version
Date: Sat, 28 Sep 2024 21:22:15 +0000
Message-ID: <345071.rc1779762176@nixpkgs.nixlore.dev>
In-Reply-To: <345071.rc1779664693@nixpkgs.nixlore.dev>
References: <345071@nixpkgs.nixlore.dev> <345071.rc1779664693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345071#discussion_r1779762176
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

This is very concise. Thank you. Let me rework this based on all the feedback ya'll have provided. I'll push changes today or tomorrow. Probably tomorrow as I'll need to learn about the rpath patching.
