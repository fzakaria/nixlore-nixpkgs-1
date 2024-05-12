From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] walksnail-osd-tool: init at 0.3.0
Date: Sun, 12 May 2024 21:00:41 +0000
Message-ID: <310812.rc1597713228@nixpkgs.nixlore.dev>
In-Reply-To: <310812.patch.e484b5b5d4a7@nixpkgs.nixlore.dev>
References: <310812@nixpkgs.nixlore.dev> <310812.patch.e484b5b5d4a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310812#discussion_r1597713228
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/walksnail-osd-tool/package.nix b/pkgs/by-name/wa/walksnail-osd-tool/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    pkg-config
> +    rustPlatform.cargoSetupHook
> +    wrapGAppsHook3
> +  ];
> +  buildInputs = [
> +    openssl
> +  ];
> +  OPENSSL_NO_VENDOR = 1;

```suggestion
  env = {
    OPENSSL_NO_VENDOR = 1;
  };
```
