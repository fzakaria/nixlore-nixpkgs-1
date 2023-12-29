From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: dlopen libsoup_3 with an absolute path
Date: Fri, 29 Dec 2023 13:16:13 +0000
Message-ID: <276408.rc1438250059@nixpkgs.nixlore.dev>
In-Reply-To: <276408.rc1436159654@nixpkgs.nixlore.dev>
References: <276408@nixpkgs.nixlore.dev> <276408.rc1436159654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276408#discussion_r1438250059
X-GitHub-Login: ghost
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

ofborg eval fails when  libsoup_3 is removed.
