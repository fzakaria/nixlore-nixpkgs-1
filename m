From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-music: init at 5.13.2
Date: Mon, 26 Aug 2024 09:03:05 +0000
Message-ID: <337425.rc1730938053@nixpkgs.nixlore.dev>
In-Reply-To: <337425.patch.549d87cb63a7@nixpkgs.nixlore.dev>
References: <337425@nixpkgs.nixlore.dev> <337425.patch.549d87cb63a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337425#discussion_r1730938053
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yandex-music/package.nix b/pkgs/by-name/ya/yandex-music/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    homepage = "https://music.yandex.ru/";
> +    downloadPage = "https://music.yandex.ru/download/";
> +    changelog = "https://github.com/cucumber-sp/yandex-music-linux/releases/tag/v5.13.2";
> +    license = lib.licenses.unfree;
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

```suggestion
    platforms = lib.platforms.linux;
```
