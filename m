From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] code-cursor: 0.45.14 -> 0.47.8
Date: Fri, 28 Mar 2025 10:36:03 +0000
Message-ID: <393609.rc2018352664@nixpkgs.nixlore.dev>
In-Reply-To: <393609.patch.bdd26e1c12af@nixpkgs.nixlore.dev>
References: <393609@nixpkgs.nixlore.dev> <393609.patch.bdd26e1c12af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393609#discussion_r2018352664
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -2,33 +2,73 @@
> [...]
> -    };
> -    aarch64-linux = fetchurl {
> -      url = "https://download.todesktop.com/230313mzl4w4u92/cursor-0.45.14-build-250219jnihavxsz-arm64.AppImage";
> -      hash = "sha256-8OUlPuPNgqbGe2x7gG+m3n3u6UDvgnVekkjJ08pVORs=";
> +      url = "https://downloads.cursor.com/production/82ef0f61c01d079d1b7e5ab04d88499d5af500e3/linux/x64/Cursor-0.47.8-82ef0f61c01d079d1b7e5ab04d88499d5af500e3.deb.glibc2.25-x86_64.AppImage";
> +      hash = "sha256-3Ph5A+x1hW0SOaX8CF7b/8Fq7eMeBkG1ju9vud6Cbn0=";
>      };
> +    # Cursor's release for aarch64-linux is the wrong version (tempoerarily).

```suggestion
    # Cursor's release for aarch64-linux is the wrong version (temporarily).
```
