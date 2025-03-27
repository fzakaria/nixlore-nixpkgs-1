From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ioitiki/code-cursor 45- > 47
Date: Thu, 27 Mar 2025 04:38:01 +0000
Message-ID: <393606.rc2015623729@nixpkgs.nixlore.dev>
In-Reply-To: <393606.patch.da0b5ee9a78e@nixpkgs.nixlore.dev>
References: <393606@nixpkgs.nixlore.dev> <393606.patch.da0b5ee9a78e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393606#discussion_r2015623729
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -69,12 +69,12 @@ stdenvNoCC.mkDerivation {
>      ${lib.optionalString hostPlatform.isLinux ''
>        cp -r bin $out/bin
>        mkdir -p $out/share/cursor
> -      cp -a ${appimageContents}/locales $out/share/cursor

These moved to a new place in the most recent builds. Script needs to be fixed instead of just deleting stuff.
