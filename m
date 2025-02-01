From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add Darwin support, bump to 0.45.8
Date: Sat, 01 Feb 2025 21:19:17 +0000
Message-ID: <374944.rc1938347631@nixpkgs.nixlore.dev>
In-Reply-To: <374944.patch.c17ae11f65a9@nixpkgs.nixlore.dev>
References: <374944@nixpkgs.nixlore.dev> <374944.patch.c17ae11f65a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374944#discussion_r1938347631
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -4,96 +4,102 @@
> [...]
> +
> +  inherit (stdenvNoCC) hostPlatform;
>  
>    sources = {
>      x86_64-linux = fetchurl {
> -      url = "https://download.todesktop.com/230313mzl4w4u92/cursor-0.44.11-build-250103fqxdt5u9z-x86_64.AppImage";
> -      hash = "sha256-eOZuofnpED9F6wic0S9m933Tb7Gq7cb/v0kRDltvFVg=";
> +      url = "https://download.todesktop.com/230313mzl4w4u92/cursor-0.45.7-build-250130nr6eorv84-x86_64.AppImage";

I don't love that the version is just hardcoded into this URL, but given that other parts of the URL will need to be updated for every version and that it's handled by the update script, this looks fine to me.
