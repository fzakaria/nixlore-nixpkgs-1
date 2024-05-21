From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raylib-python-cffi: init at 5.0.0.2, physac: init at 2.5-unstable-2024-05-21, raygui: init at 4.0-unstable-2024-05-21
Date: Tue, 21 May 2024 06:05:25 +0000
Message-ID: <313278.rc1607692016@nixpkgs.nixlore.dev>
In-Reply-To: <313278.patch.7d0aaba0cddc@nixpkgs.nixlore.dev>
References: <313278@nixpkgs.nixlore.dev> <313278.patch.7d0aaba0cddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313278#discussion_r1607692016
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/raylib-python-cffi/default.nix b/pkgs/development/python-modules/raylib-python-cffi/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  build-system = [
> +    setuptools
> +    cffi
> +  ];
> +
> +  patches = [
> +    # This patch fixes to the builder script functio to call pkg-config

```suggestion
    # This patch fixes to the builder script function to call pkg-config
```
