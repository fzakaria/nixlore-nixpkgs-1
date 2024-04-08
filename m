From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Mon, 08 Apr 2024 11:58:27 +0000
Message-ID: <284010.rc1555698992@nixpkgs.nixlore.dev>
In-Reply-To: <284010.rc1551308509@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev> <284010.rc1551308509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#discussion_r1555698992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -0,0 +1,220 @@
> [...]
> +    ln -s $out/bin/zed-stable $out/bin/zed
> +    install -D ${src}/crates/zed/resources/app-icon@2x.png $out/share/icons/hicolor/1024x1024@2x/apps/Zed.png
> +    install -D ${src}/crates/zed/resources/app-icon.png $out/share/icons/hicolor/512x512/apps/Zed.png
> +    cp -r ${
> +      makeDesktopItem {
> +        name = "dev.zed.Zed";
> +        exec = "zed-stable %F";
> +        tryExec = "zed-stable";

I tried to search for stable but didn't find anything in the repo but if it depends on some variable from somewhere it is obvious why I couldn't find it.
