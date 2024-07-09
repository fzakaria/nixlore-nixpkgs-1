From: "RAVENz46" <RAVENz46@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] szyszka: Add desktop icon
Date: Tue, 09 Jul 2024 23:17:59 +0000
Message-ID: <325831.rc1671344787@nixpkgs.nixlore.dev>
In-Reply-To: <325831.rc1670472358@nixpkgs.nixlore.dev>
References: <325831@nixpkgs.nixlore.dev> <325831.rc1670472358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325831#discussion_r1671344787
X-GitHub-Login: RAVENz46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/szyszka/default.nix b/pkgs/tools/misc/szyszka/default.nix
> @@ -42,6 +42,18 @@ rustPlatform.buildRustPackage rec {
>      Foundation
>    ]);
>  
> +  preBuild = ''
> +    mkdir -p $out/share/{applications,icons/hicolor/scalable/apps,metainfo}
> +
> +    install -m 444 \
> +        -D $src/data/com.github.qarmin.szyszka.desktop \

I see, thanks!
