From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Thu, 01 May 2025 19:59:59 +0000
Message-ID: <309327.rc2070731483@nixpkgs.nixlore.dev>
In-Reply-To: <309327.patch.3be662c31b6c@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev> <309327.patch.3be662c31b6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#discussion_r2070731483
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus-unwrapped/package.nix b/pkgs/by-name/ol/olympus-unwrapped/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +    bsdtar --format zip --strip-components 1 -cf ${phome}/olympus.love src
> +  '';
> +
> +  postInstall = ''
> +    install -Dm644 lib-linux/olympus.desktop $out/share/applications/olympus.desktop
> +    install -Dm644 src/data/icon.png $out/share/icons/hicolor/128x128/apps/olympus.png
> +    install -Dm644 LICENSE $out/share/licenses/${pname}/LICENSE

```suggestion
    install -Dm644 LICENSE $out/share/licenses/olympus/LICENSE
```
