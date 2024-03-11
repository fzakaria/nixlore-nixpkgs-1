From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprcursor: init at 0.1.4
Date: Mon, 11 Mar 2024 23:39:46 +0000
Message-ID: <294648.rc1520549521@nixpkgs.nixlore.dev>
In-Reply-To: <294648.patch.d8fe908e3944@nixpkgs.nixlore.dev>
References: <294648@nixpkgs.nixlore.dev> <294648.patch.d8fe908e3944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294648#discussion_r1520549521
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprcursor/package.nix b/pkgs/by-name/hy/hyprcursor/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://github.com/hyprwm/hyprcursor";
> +    description = "The hyprland cursor format, library and utilities";
> +    license = lib.licenses.bsd3;

```suggestion
    description = "The hyprland cursor format, library and utilities";
    changelog = "https://github.com/hyprwm/hyprcursor/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.bsd3;
```
