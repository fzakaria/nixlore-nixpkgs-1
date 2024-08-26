From: "camerondugan" <camerondugan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] (deprecated) cosmic-player: init at unstable-2024-03-13
Date: Mon, 26 Aug 2024 21:42:55 +0000
Message-ID: <330167.rc1731859202@nixpkgs.nixlore.dev>
In-Reply-To: <330167.patch.b3e691689bbf@nixpkgs.nixlore.dev>
References: <330167@nixpkgs.nixlore.dev> <330167.patch.b3e691689bbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330167#discussion_r1731859202
X-GitHub-Login: camerondugan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +      "taffy-0.3.11" = "sha256-SCx9GEIJjWdoNVyq+RZAGn0N71qraKZxf9ZWhvyzLaI=";
> +      "winit-0.29.10" = "sha256-ScTII2AzK3SC8MVeASZ9jhVWsEaGrSQ2BnApTxgfxK4=";
> +    };
> +  };
> +
> +  nativeBuildInputs =
> +    [ just pkg-config makeBinaryWrapper rustPlatform.bindgenHook ];
> +  buildInputs = [ wayland libxkbcommon alsa-lib ffmpeg llvmPackages.clang ];

```suggestion
  buildInputs = [ 
    wayland 
    libxkbcommon 
    alsa-lib 
    ffmpeg 
    llvmPackages.clang 
  ];
```
