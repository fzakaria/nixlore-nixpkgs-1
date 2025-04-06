From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.yandex-station: init at 3.18.3
Date: Sun, 06 Apr 2025 13:48:54 +0000
Message-ID: <390463.rc2030158032@nixpkgs.nixlore.dev>
In-Reply-To: <390463.patch.9d47249c616e@nixpkgs.nixlore.dev>
References: <390463@nixpkgs.nixlore.dev> <390463.patch.9d47249c616e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390463#discussion_r2030158032
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix b/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    zeroconf
> +  ];
> +  meta = {
> +    description = "Управление Яндекс.Станцией и другими устройствами умного дома с Алисой из Home Assistant";
> +    homepage = "https://github.com/AlexxIT/YandexStation";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ferrine ];
> +    platforms = lib.platforms.all;

```suggestion
```

The builder already inherits home-assistant's platform. This overrides it and increases the scope unnecessarily.
