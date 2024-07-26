From: "RAVENz46" <RAVENz46@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] szyszka: Add desktop icon
Date: Fri, 26 Jul 2024 03:53:49 +0000
Message-ID: <325831.rc1692453888@nixpkgs.nixlore.dev>
In-Reply-To: <325831.rc1691684648@nixpkgs.nixlore.dev>
References: <325831@nixpkgs.nixlore.dev> <325831.rc1691684648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325831#discussion_r1692453888
X-GitHub-Login: RAVENz46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/szyszka/default.nix b/pkgs/tools/misc/szyszka/default.nix
> @@ -42,6 +42,18 @@ rustPlatform.buildRustPackage rec {
> [...]
> +
> +    install -m 444 \
> +        -D data/com.github.qarmin.szyszka.desktop \
> +        -t $out/share/applications
> +    install -m 444 \
> +        -D data/com.github.qarmin.szyszka.metainfo.xml \
> +        -t $out/share/metainfo
> +    cp data/icons/com.github.qarmin.szyszka.svg $out/share/icons/hicolor/scalable/apps/

@Aleksanaa Done!
