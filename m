From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] webkitgtk: refactor top-level to deprecate default ABI version
Date: Fri, 11 Oct 2024 06:53:31 +0000
Message-ID: <345611.rc1796503325@nixpkgs.nixlore.dev>
In-Reply-To: <345611.patch.ccec93c1c748@nixpkgs.nixlore.dev>
References: <345611@nixpkgs.nixlore.dev> <345611.patch.ccec93c1c748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345611#discussion_r1796503325
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bambu-studio/default.nix b/pkgs/applications/misc/bambu-studio/default.nix
> @@ -110,13 +110,13 @@ stdenv.mkDerivation rec {
> [...]
> +    webkitgtk_4_0
>      wxGTK31'
>      xorg.libX11
>    ] ++ lib.optionals withSystemd [ systemd ] ++ checkInputs;
>  
>    patches = [
> -    # Fix for webkitgtk linking
> +    # Fix for webkitgtk_4_0 linking

Probably not needed.
