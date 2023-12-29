From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labwc-tweaks: init at unstable-2023-12-08
Date: Fri, 29 Dec 2023 14:00:09 +0000
Message-ID: <277205.rc1438266968@nixpkgs.nixlore.dev>
In-Reply-To: <277205.patch.7eefd6388660@nixpkgs.nixlore.dev>
References: <277205@nixpkgs.nixlore.dev> <277205.patch.7eefd6388660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277205#discussion_r1438266968
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labwc-tweaks/package.nix b/pkgs/by-name/la/labwc-tweaks/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/labwc/labwc-tweaks";
> +    description = "Configuration gui app for labwc";
> +    license = lib.licenses.gpl2Plus;
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ romildo ];

```suggestion
    maintainers = with lib.maintainers; [ romildo ];
    mainProgram = "labwc-tweaks";
```
