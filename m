From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sillytavern: init at 1.11.5
Date: Fri, 05 Apr 2024 23:43:42 +0000
Message-ID: <287908.rc1554435006@nixpkgs.nixlore.dev>
In-Reply-To: <287908.patch.3f57efd27607@nixpkgs.nixlore.dev>
References: <287908@nixpkgs.nixlore.dev> <287908.patch.3f57efd27607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287908#discussion_r1554435006
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sillytavern/package.nix b/pkgs/by-name/si/sillytavern/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +        cp public/img/apple-icon-72x72.png $out/share/icons/hicolor/72x72/apps/${pname}.png
> +        install -Dm644 ${desktopFile} $out/share/applications/${pname}.desktop
> +        mv * $out/share/${pname}
> +
> +    # Name here and at configuration folder can't be equal otherwise it will conflict and make the config folder unwritable (for the files/folder with the same name)
> +        mv $out/share/${pname}/public $out/share/${pname}/publicc
> +        mv $out/share/${pname}/default $out/share/${pname}/defaultt
> +

```suggestion
```
