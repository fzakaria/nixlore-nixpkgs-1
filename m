From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flatpak: fix static
Date: Mon, 17 Feb 2025 14:12:33 +0000
Message-ID: <382627.rc1958307510@nixpkgs.nixlore.dev>
In-Reply-To: <382627.rc1957409770@nixpkgs.nixlore.dev>
References: <382627@nixpkgs.nixlore.dev> <382627.rc1957409770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382627#discussion_r1958307510
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/malcontent/default.nix b/pkgs/development/libraries/malcontent/default.nix
> @@ -101,6 +101,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://gitlab.freedesktop.org/pwithnall/malcontent";
>      license = licenses.lgpl21Plus;
>      maintainers = with maintainers; [ jtojnar ];
> -    platforms = platforms.unix;
> +    inherit (polkit.meta) platforms badPlatforms;

I skipped the commit message :)
