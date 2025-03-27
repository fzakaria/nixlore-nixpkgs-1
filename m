From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ioitiki/code-cursor 45- > 47
Date: Thu, 27 Mar 2025 04:36:54 +0000
Message-ID: <393606.rc2015623029@nixpkgs.nixlore.dev>
In-Reply-To: <393606.patch.da0b5ee9a78e@nixpkgs.nixlore.dev>
References: <393606@nixpkgs.nixlore.dev> <393606.patch.da0b5ee9a78e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393606#discussion_r2015623029
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -69,12 +69,12 @@ stdenvNoCC.mkDerivation {
> [...]
>        cp -r bin $out/bin
>        mkdir -p $out/share/cursor
> -      cp -a ${appimageContents}/locales $out/share/cursor
> -      cp -a ${appimageContents}/resources $out/share/cursor
> -      cp -a ${appimageContents}/usr/share/icons $out/share/
> -      install -Dm 644 ${appimageContents}/cursor.desktop -t $out/share/applications/
>  
> -      substituteInPlace $out/share/applications/cursor.desktop --replace-fail "AppRun" "cursor"

This shouldn't be deleted
