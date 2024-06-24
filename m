From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesonlsp: init at 4.2.2
Date: Mon, 24 Jun 2024 14:46:03 +0000
Message-ID: <269042.rc1651168566@nixpkgs.nixlore.dev>
In-Reply-To: <269042.patch.f6bed958b88b@nixpkgs.nixlore.dev>
References: <269042@nixpkgs.nixlore.dev> <269042.patch.f6bed958b88b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269042#discussion_r1651168566
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mesonlsp/package.nix b/pkgs/by-name/me/mesonlsp/package.nix
> @@ -0,0 +1,147 @@
> [...]
> +    description = "An unofficial, unendorsed language server for meson written in C++";
> +    homepage = "https://github.com/JCWasmx86/mesonlsp";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.unix;
> +    mainProgram = "mesonlsp";
> +    maintainers = with maintainers; [ paveloom ];
> +  };
> +})

```suggestion
  meta = {
    description = "An unofficial, unendorsed language server for meson written in C++";
    homepage = "https://github.com/JCWasmx86/mesonlsp";
    changelog = "https://github.com/JCWasmx86/mesonlsp/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.gpl3Plus;
    platforms = lib.platforms.unix;
    mainProgram = "mesonlsp";
    maintainers = with lib.maintainers; [ paveloom ];
  };
})
```
