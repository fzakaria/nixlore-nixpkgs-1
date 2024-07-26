From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] g4music: 3.7.2 -> 3.8 and rename package to gapless
Date: Fri, 26 Jul 2024 02:14:30 +0000
Message-ID: <330019.rc1692407604@nixpkgs.nixlore.dev>
In-Reply-To: <330019.patch.d99035decc3d@nixpkgs.nixlore.dev>
References: <330019@nixpkgs.nixlore.dev> <330019.patch.d99035decc3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330019#discussion_r1692407604
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gapless/package.nix b/pkgs/by-name/ga/gapless/package.nix
> @@ -54,7 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
>      mainProgram = "g4music";
>      homepage = "https://gitlab.gnome.org/neithern/g4music";
>      license = licenses.gpl3Only;
> -    maintainers = with maintainers; [ magnouvean ];

Are you going to abandon this package?
