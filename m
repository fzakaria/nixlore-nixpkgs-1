From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: dlopen libsoup_3 with an absolute path
Date: Thu, 29 Feb 2024 18:26:18 +0000
Message-ID: <276408.rc1508006507@nixpkgs.nixlore.dev>
In-Reply-To: <276408.rc1508002101@nixpkgs.nixlore.dev>
References: <276408@nixpkgs.nixlore.dev> <276408.rc1508002101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276408#discussion_r1508006507
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
> @@ -102,8 +111,9 @@ stdenv.mkDerivation rec {
>      gdk-pixbuf
>      aalib
>      libcaca
> -    libsoup
> +    libsoup_3
>      libshout
> +    libxml2

libsoup_3 does not propagate it.
