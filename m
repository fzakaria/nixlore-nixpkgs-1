From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-devtools: update static-files for reproduciblity
Date: Thu, 12 Jun 2025 12:05:32 +0000
Message-ID: <415568.rc2142563023@nixpkgs.nixlore.dev>
In-Reply-To: <415568.rc2142500329@nixpkgs.nixlore.dev>
References: <415568@nixpkgs.nixlore.dev> <415568.rc2142500329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415568#discussion_r2142563023
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/devtools/default.nix b/pkgs/development/libraries/gstreamer/devtools/default.nix
> @@ -54,6 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
>        stripLen = 2;

given that it worked I assumed the builder would enter the `sourceRoot` before applying the patches, though admittedly I didn't check
