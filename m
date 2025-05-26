From: "biscanli" <biscanli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pied: add and update dependencies
Date: Mon, 26 May 2025 12:10:57 +0000
Message-ID: <408544.rc2107204539@nixpkgs.nixlore.dev>
In-Reply-To: <408544.rc2101083187@nixpkgs.nixlore.dev>
References: <408544@nixpkgs.nixlore.dev> <408544.rc2101083187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408544#discussion_r2107204539
X-GitHub-Login: biscanli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pied/package.nix b/pkgs/by-name/pi/pied/package.nix
> @@ -25,11 +27,14 @@ flutter327.buildFlutterApplication rec {
>      gst_all_1.gst-plugins-base
>      gst_all_1.gst-plugins-good
>      gst_all_1.gst-plugins-bad
> +    killall
> +    piper-tts

Oo makes sense, so since the derivation already has the path in, nix knows to try and build `piper-tts` and if it doesn't build `pied` also will fail. The more you know :rainbow:
