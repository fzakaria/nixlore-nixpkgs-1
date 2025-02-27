From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wemeet: init at 3.19.2.400
Date: Thu, 27 Feb 2025 14:47:34 +0000
Message-ID: <379095.rc1973728971@nixpkgs.nixlore.dev>
In-Reply-To: <379095.patch.930539872994@nixpkgs.nixlore.dev>
References: <379095@nixpkgs.nixlore.dev> <379095.patch.930539872994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379095#discussion_r1973728971
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
> @@ -0,0 +1,250 @@
> [...]
> +    cp -r $out/app/wemeet/icons $out/share/icons || true
> +    install -Dm0644 $out/app/wemeet/wemeet.svg $out/share/icons/hicolor/scalable/apps/wemeet.svg
> +    ln -s $out/app/wemeet/bin/raw/xcast.conf $out/app/wemeet/bin/xcast.conf
> +    ln -s $out/app/wemeet/plugins $out/app/wemeet/lib/plugins
> +    ln -s $out/app/wemeet/resources $out/app/wemeet/lib/resources
> +    mkdir -p $out/app/wemeet/lib/translations
> +    ln -s $out/app/wemeet/translations/qtwebengine_locales $out/app/wemeet/lib/translations/qtwebengine_locales
> +    runHook postInstall

```suggestion
    ln -s $out/app/wemeet/translations/qtwebengine_locales $out/app/wemeet/lib/translations/qtwebengine_locales
    
    runHook postInstall
```
