From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] telegram-mac-bin: init at 13.4.0.283679
Date: Fri, 08 Aug 2025 06:41:08 +0000
Message-ID: <403243.rc2262073154@nixpkgs.nixlore.dev>
In-Reply-To: <403243.patch.0dac36987704@nixpkgs.nixlore.dev>
References: <403243@nixpkgs.nixlore.dev> <403243.patch.0dac36987704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403243#discussion_r2262073154
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/telegram-mac-bin/package.nix b/pkgs/by-name/te/telegram-mac-bin/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  meta = with lib; {
> +    description = "Telegram for macOS";
> +    license = licenses.unfree;
> +    platforms = platforms.darwin;
> +    homepage = "https://mac.telegram.org/";
> +    maintainers = with maintainers; [ kecrily ];
> +    mainProgram = "Telegram";
> +  };

```suggestion
  meta = {
    description = "Telegram for macOS";
    license = lib.licenses.unfree;
    platforms = lib.platforms.darwin;
    homepage = "https://mac.telegram.org/";
    maintainers = with lib.maintainers; [ kecrily ];
    mainProgram = "Telegram";
  };
```
