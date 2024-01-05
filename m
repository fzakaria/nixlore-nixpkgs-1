From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labwc-menu-generator: init at unstable-2023-10-31
Date: Fri, 05 Jan 2024 15:23:07 +0000
Message-ID: <278491.rc1443005700@nixpkgs.nixlore.dev>
In-Reply-To: <278491.patch.5505adb76885@nixpkgs.nixlore.dev>
References: <278491@nixpkgs.nixlore.dev> <278491.patch.5505adb76885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278491#discussion_r1443005700
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labwc-menu-generator/package.nix b/pkgs/by-name/la/labwc-menu-generator/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/labwc/labwc-menu-generator";
> +    description = "Menu generator for labwc";
> +    mainProgram = "labwc-menu-generator";
> +    license = lib.licenses.gpl2Only;
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ romildo ];

```suggestion
    license = lib.licenses.gpl2Only;
    mainProgram = "labwc-menu-generator";
    maintainers = with lib.maintainers; [ AndersonTorres romildo ];
    platforms = lib.platforms.unix;
```
