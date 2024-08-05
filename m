From: "eihqnh" <eihqnh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sniffnet: add libxkbcommon to rpath
Date: Mon, 05 Aug 2024 17:37:48 +0000
Message-ID: <332383.rc1704441399@nixpkgs.nixlore.dev>
In-Reply-To: <332383.rc1704350106@nixpkgs.nixlore.dev>
References: <332383@nixpkgs.nixlore.dev> <332383.rc1704350106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332383#discussion_r1704441399
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffnet/default.nix b/pkgs/applications/networking/sniffnet/default.nix
> @@ -40,6 +41,7 @@ rustPlatform.buildRustPackage rec {
>      xorg.libXcursor
>      xorg.libXi
>      xorg.libXrandr
> +    libxkbcommon

My bad, I'm sorry. Thank you very much.
