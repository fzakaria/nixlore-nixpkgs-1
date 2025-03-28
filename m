From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pakku: Add package
Date: Fri, 28 Mar 2025 00:32:25 +0000
Message-ID: <389959.rc2017755691@nixpkgs.nixlore.dev>
In-Reply-To: <389959.patch.b6e444efa60a@nixpkgs.nixlore.dev>
References: <389959@nixpkgs.nixlore.dev> <389959.patch.b6e444efa60a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389959#discussion_r2017755691
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pakku/package.nix b/pkgs/by-name/pa/pakku/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    sourceProvenance = with sourceTypes; [
> +      fromSource
> +      binaryBytecode
> +    ];
> +    license = licenses.eupl12;
> +    maintainers = with lib.maintainers; [ Squawkykaka ];
> +    mainProgram = "pakku";
> +    platforms = lib.platforms.all;

```suggestion
  meta = {
    description = "A multiplatform modpack manager for Minecraft: Java Edition. Create modpacks for CurseForge, Modrinth or both simultaneously";
    homepage = "https://github.com/juraj-hrivnak/Pakku";
    sourceProvenance = with lib.sourceTypes; [
      fromSource
      binaryBytecode
    ];
    license = lib.licenses.eupl12;
    maintainers = with lib.maintainers; [ Squawkykaka ];
    mainProgram = "pakku";
    platforms = lib.platforms.all;
```
