From: "biscanli" <biscanli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pied: add and update dependencies
Date: Wed, 23 Jul 2025 15:13:32 +0000
Message-ID: <408544.rc2225916182@nixpkgs.nixlore.dev>
In-Reply-To: <408544.rc2225410267@nixpkgs.nixlore.dev>
References: <408544@nixpkgs.nixlore.dev> <408544.rc2225410267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408544#discussion_r2225916182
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

Good catch! This one is on me, especially for `piper-tts`. @pinage404 already caught that and I removed `piper-tts` from the PR but I did it with the github GUI so when I force pushed it was overridden. Removing `piper-tts` now. Not sure where is the right place for `killall` tho, where should we put it?
