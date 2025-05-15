From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow: init at 3.0.0
Date: Thu, 15 May 2025 11:36:41 +0000
Message-ID: <406732.rc2090969708@nixpkgs.nixlore.dev>
In-Reply-To: <406732.patch.f94d0e7ca60b@nixpkgs.nixlore.dev>
References: <406732@nixpkgs.nixlore.dev> <406732.patch.f94d0e7ca60b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406732#discussion_r2090969708
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arrow/package.nix b/pkgs/by-name/ar/arrow/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    install -D -m 755 -t $out/libexec ./build/Arrow
> +    install -D -m 644 -t $out/libexec ./build/Arrow.pck
> +
> +    install -d -m 755 $out/bin
> +    ln -s $out/libexec/Arrow $out/bin/Arrow
> +
> +    install -d -m 755 $out/share/icons/hicolor/256x256/apps
> +    install -vD ./build/icon.png $out/share/icons/hicolor/256x256/apps/Arrow.png

```suggestion
    install -vD icon.svg $out/share/icons/hicolor/scalable/apps/Arrow.svg
```
