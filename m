From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaults: init at 0.6.1
Date: Sat, 30 Dec 2023 19:00:02 +0000
Message-ID: <277746.rc1438685752@nixpkgs.nixlore.dev>
In-Reply-To: <277746.patch.67d6a417bf07@nixpkgs.nixlore.dev>
References: <277746@nixpkgs.nixlore.dev> <277746.patch.67d6a417bf07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277746#discussion_r1438685752
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vaults/package.nix b/pkgs/by-name/va/vaults/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    cmake
> +    pkg-config
> +    python3
> +    wrapGAppsHook
> +    cargo
> +    rustc
> +    rustPlatform.cargoSetupHook
> +  ];

```suggestion
  nativeBuildInputs = [
    desktop-file-utils
    meson
    ninja
    cmake
    pkg-config
    wrapGAppsHook
    cargo
    rustc
    rustPlatform.cargoSetupHook
  ];
```
The removed items only need to be in `buildInputs`
