From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pakku: init at 1.2.1
Date: Mon, 30 Jun 2025 04:19:46 +0000
Message-ID: <421153.rc2174183755@nixpkgs.nixlore.dev>
In-Reply-To: <421153.patch.56457dba070b@nixpkgs.nixlore.dev>
References: <421153@nixpkgs.nixlore.dev> <421153.patch.56457dba070b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421153#discussion_r2174183755
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pakku/package.nix b/pkgs/by-name/pa/pakku/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +      It's a package manager that significantly simplifies Minecraft modpack development, inspired by package managers like npm and Cargo. In addition to package management itself, it enables support for version control, simplifies collaboration options, and adds support for CI/CD.
> +    '';
> +    homepage = "https://github.com/juraj-hrivnak/Pakku";
> +    downloadPage = "https://github.com/juraj-hrivnak/Pakku/releases/tag/v${finalAttrs.version}";
> +    changelog = "https://github.com/juraj-hrivnak/Pakku/releases/tag/v${finalAttrs.version}";
> +    mainProgram = "pakku";
> +    license = lib.licenses.eupl12;
> +    platforms = lib.platforms.all;

```suggestion
    platforms = jre.meta.platforms;
```
