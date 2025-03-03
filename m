From: "SeineEloquenz" <SeineEloquenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] televido: 0.4.0 -> 0.5.0
Date: Mon, 03 Mar 2025 16:55:40 +0000
Message-ID: <386469.rc1977858150@nixpkgs.nixlore.dev>
In-Reply-To: <386469.patch.6a0034b2fb83@nixpkgs.nixlore.dev>
References: <386469@nixpkgs.nixlore.dev> <386469.patch.6a0034b2fb83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386469#discussion_r1977858150
X-GitHub-Login: SeineEloquenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/televido/package.nix b/pkgs/by-name/te/televido/package.nix
> @@ -47,14 +49,17 @@ stdenv.mkDerivation rec {
>    buildInputs = [
>      libadwaita
>      desktop-file-utils
> +    clapper
> +    gst_all_1.gstreamer
> +    gst_all_1.gst-plugins-base

While trying to play a stream from the ZDF Mediathek I got an error because of a missing h264 plugin for gstreamer,  `gst_all_1.gst-libav` seems to provide the plugin
