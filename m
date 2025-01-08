From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerouting: init at 2.1.0
Date: Wed, 08 Jan 2025 15:43:11 +0000
Message-ID: <371943.rc1907396403@nixpkgs.nixlore.dev>
In-Reply-To: <371943.patch.c344ec670a3e@nixpkgs.nixlore.dev>
References: <371943@nixpkgs.nixlore.dev> <371943.patch.c344ec670a3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371943#discussion_r1907396403
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freerouting/package.nix b/pkgs/by-name/fr/freerouting/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +      Freerouting is an advanced autorouter for all PCB programs that support
> +      the standard Specctra or Electra DSN interface. '';
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [ srounce ];
> +    platforms = with lib.platforms; [
> +      linux
> +      darwin
> +    ];

```suggestion
    platforms = with lib.platforms; linux ++ darwin;
```
