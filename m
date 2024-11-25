From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: set meta.mainProgram
Date: Mon, 25 Nov 2024 23:09:12 +0000
Message-ID: <358995.rc1857456866@nixpkgs.nixlore.dev>
In-Reply-To: <358995.rc1856645521@nixpkgs.nixlore.dev>
References: <358995@nixpkgs.nixlore.dev> <358995.rc1856645521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358995#discussion_r1857456866
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
> @@ -266,5 +266,6 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.lgpl21Plus;
>      maintainers = with lib.maintainers; [ getchoo ];
>      platforms = lib.platforms.linux;
> +    mainProgram = "flatpak";

There's not really a standard; I just personally follow the order they're listed in the [Meta-attributes chapter](https://nixos.org/manual/nixpkgs/unstable/#chap-meta) of the manual
