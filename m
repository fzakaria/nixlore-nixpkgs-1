From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-devtools: update static-files for reproduciblity
Date: Tue, 17 Jun 2025 20:54:41 +0000
Message-ID: <415568.rc2153153245@nixpkgs.nixlore.dev>
In-Reply-To: <415568.patch.fbda3e311c78@nixpkgs.nixlore.dev>
References: <415568@nixpkgs.nixlore.dev> <415568.patch.fbda3e311c78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415568#discussion_r2153153245
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/devtools/default.nix b/pkgs/development/libraries/gstreamer/devtools/default.nix
> @@ -54,6 +63,13 @@ stdenv.mkDerivation (finalAttrs: {
>        stripLen = 2;
>        hash = "sha256-CpBFTmdn+VO6ZeNe6NZR6ELvakZqQdaF3o3G5TSDuUU=";
>      })
> +    # dots-viewer: sort static files
> +    # https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/9208

(it was merged upstream so we can `fetchpatch` it now)
