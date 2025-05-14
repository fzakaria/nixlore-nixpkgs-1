From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wally: init at 0.3.2
Date: Wed, 14 May 2025 11:53:28 +0000
Message-ID: <406812.rc2088758927@nixpkgs.nixlore.dev>
In-Reply-To: <406812.patch.8f971720cc82@nixpkgs.nixlore.dev>
References: <406812@nixpkgs.nixlore.dev> <406812.patch.8f971720cc82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406812#discussion_r2088758927
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wally/package.nix b/pkgs/by-name/wa/wally/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    description = "Wally is a modern package manager for Roblox projects inspired by Cargo";
> +    homepage = "https://github.com/UpliftGames/wally";
> +    downloadPage = "https://github.com/UpliftGames/wally/releases/tag/v${finalAttrs.version}";
> +    changelog = "https://github.com/UpliftGames/wally/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.mpl20;
> +    maintainers = with lib.maintainers; [ anninzy ];
> +    mainProgram = "wally";
> +    platforms = lib.platforms.all;

```suggestion
```

The `rustPlatform.buildRustPackage` sets platforms available to rust
