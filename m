From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raylib-python-cffi: init at 5.0.0.2, physac: init at 2.5-unstable-2024-05-21, raygui: init at 4.0-unstable-2024-05-21
Date: Tue, 21 May 2024 06:04:41 +0000
Message-ID: <313278.rc1607691422@nixpkgs.nixlore.dev>
In-Reply-To: <313278.patch.7d0aaba0cddc@nixpkgs.nixlore.dev>
References: <313278@nixpkgs.nixlore.dev> <313278.patch.7d0aaba0cddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313278#discussion_r1607691422
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/raylib-python-cffi/default.nix b/pkgs/development/python-modules/raylib-python-cffi/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    libffi
> +    raylib
> +    physac
> +    raygui
> +  ];
> +
> +  meta = {
> +    description = "Python CFFI bindings for Raylib.";

```suggestion
    description = "Python CFFI bindings for Raylib";
```
Please remove a trailing period.
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
