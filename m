From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Fix indentation in strings
Date: Mon, 21 Oct 2024 18:52:55 +0000
Message-ID: <350296.rc1809338555@nixpkgs.nixlore.dev>
In-Reply-To: <350296.r2383071552@nixpkgs.nixlore.dev>
References: <350296@nixpkgs.nixlore.dev> <350296.r2383071552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350296#discussion_r1809338555
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shanggu-fonts/package.nix b/pkgs/by-name/sh/shanggu-fonts/package.nix
> @@ -51,8 +51,8 @@ stdenvNoCC.mkDerivation {
>      + lib.strings.concatLines (
>        lib.lists.forEach (builtins.attrNames source) (
>          name: (''
> -          install -Dm444 ${name}/*.ttc -t $'' + name + ''/share/fonts/truetype
> -          ln -s $'' + name + ''/share/fonts/truetype/*.ttc $out/share/fonts/truetype
> +          install -Dm444 ${name}/*.ttc -t ''$${name}/share/fonts/truetype
> +          ln -s ''$${name}/share/fonts/truetype/*.ttc $out/share/fonts/truetype
>            ''

That still looks off 😅
