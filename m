From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrc-get: 1.5.2 -> 1.8.0
Date: Sun, 07 Apr 2024 10:08:49 +0000
Message-ID: <302297.rc1554889787@nixpkgs.nixlore.dev>
In-Reply-To: <302297.patch.adae70b64598@nixpkgs.nixlore.dev>
References: <302297@nixpkgs.nixlore.dev> <302297.patch.adae70b64598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302297#discussion_r1554889787
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vrc-get/default.nix b/pkgs/tools/misc/vrc-get/default.nix
> @@ -1,28 +1,26 @@
> [...]
>  
>    nativeBuildInputs = [ pkg-config ];
>  
> -  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ Security SystemConfiguration ];
> +  buildInputs = lib.optionals stdenv.isDarwin [ Security SystemConfiguration ];
>  
>    # Make openssl-sys use pkg-config.
>    OPENSSL_NO_VENDOR = 1;

```suggestion
```
