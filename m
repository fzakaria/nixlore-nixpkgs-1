From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-music: init at 5.13.2
Date: Mon, 21 Oct 2024 15:48:22 +0000
Message-ID: <337425.rc1809076540@nixpkgs.nixlore.dev>
In-Reply-To: <337425.patch.549d87cb63a7@nixpkgs.nixlore.dev>
References: <337425@nixpkgs.nixlore.dev> <337425.patch.549d87cb63a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337425#discussion_r1809076540
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yandex-music/package.nix b/pkgs/by-name/ya/yandex-music/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Yandex Music - Personal recommendations, selections for any occasion and new music";
> +    homepage = "https://music.yandex.ru/";
> +    downloadPage = "https://music.yandex.ru/download/";
> +    changelog = "https://github.com/cucumber-sp/yandex-music-linux/releases/tag/v5.13.2";

```suggestion
    changelog = "https://github.com/cucumber-sp/yandex-music-linux/releases/tag/v${version}";
```
