From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-devtools: update static-files for reproduciblity
Date: Thu, 12 Jun 2025 11:41:48 +0000
Message-ID: <415568.rc2142495797@nixpkgs.nixlore.dev>
In-Reply-To: <415568.patch.fbda3e311c78@nixpkgs.nixlore.dev>
References: <415568@nixpkgs.nixlore.dev> <415568.patch.fbda3e311c78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415568#discussion_r2142495797
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/devtools/default.nix b/pkgs/development/libraries/gstreamer/devtools/default.nix
> @@ -54,6 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
>        stripLen = 2;
>        hash = "sha256-CpBFTmdn+VO6ZeNe6NZR6ELvakZqQdaF3o3G5TSDuUU=";
>      })
> +    ./update-static-files.patch

Could you also open a PR against GStreamer and link it in a comment, so that this is not a downstream patch forever?
