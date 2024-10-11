From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] webkitgtk: refactor top-level to deprecate default ABI version
Date: Fri, 11 Oct 2024 06:54:12 +0000
Message-ID: <345611.rc1796503900@nixpkgs.nixlore.dev>
In-Reply-To: <345611.patch.ccec93c1c748@nixpkgs.nixlore.dev>
References: <345611@nixpkgs.nixlore.dev> <345611.patch.ccec93c1c748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345611#discussion_r1796503900
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/surf/default.nix b/pkgs/applications/networking/browsers/surf/default.nix
> @@ -24,9 +24,9 @@ stdenv.mkDerivation rec {
>      gsettings-desktop-schemas
>      gtk
>      libsoup
> -    webkitgtk
> +    webkitgtk_4_0
>    ] ++ (with gst_all_1; [
> -    # Audio & video support for webkitgtk WebView
> +    # Audio & video support for webkitgtk_4_0 WebView

Here too.
