From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] localsend: remove absolute path in desktop entry
Date: Tue, 15 Oct 2024 10:45:10 +0000
Message-ID: <348584.rc1800910826@nixpkgs.nixlore.dev>
In-Reply-To: <348584.patch.6c4df89baca2@nixpkgs.nixlore.dev>
References: <348584@nixpkgs.nixlore.dev> <348584.patch.6c4df89baca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348584#discussion_r1800910826
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/localsend/package.nix b/pkgs/by-name/lo/localsend/package.nix
> @@ -47,12 +47,11 @@ let
>        done
>        mkdir -p $out/share/applications
>        cp $desktopItem/share/applications/*.desktop $out/share/applications

Please use copyDesktopItems instead.
