From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrio-desktop: re-add tetrio-plus, now from source
Date: Wed, 03 Apr 2024 07:37:45 +0000
Message-ID: <301169.rc1549095647@nixpkgs.nixlore.dev>
In-Reply-To: <301169.patch.3e9e7d092f59@nixpkgs.nixlore.dev>
References: <301169@nixpkgs.nixlore.dev> <301169.patch.3e9e7d092f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301169#discussion_r1549095647
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetrio-desktop/tetrio-plus.nix b/pkgs/by-name/te/tetrio-desktop/tetrio-plus.nix
> @@ -0,0 +1,120 @@
> [...]
> +    runHook preBuild
> +
> +    ln -s ${tetrio-src}/opt/TETR.IO/resources/app.asar app.asar
> +    node ./scripts/build-electron.js
> +
> +    cp -r $src out/tetrioplus
> +
> +    chmod 755 out/tetrioplus/source/lib/

some jank permissions stuff with how im installing files, same with the install command above
