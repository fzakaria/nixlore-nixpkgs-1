From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] satochip-utils: init at 0.4.0-beta
Date: Sat, 31 Jan 2026 19:22:32 +0000
Message-ID: <402608.rc2749897761@nixpkgs.nixlore.dev>
In-Reply-To: <402608.patch.d9b65240445b@nixpkgs.nixlore.dev>
References: <402608@nixpkgs.nixlore.dev> <402608.patch.d9b65240445b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402608#discussion_r2749897761
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satochip-utils/package.nix b/pkgs/by-name/sa/satochip-utils/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    pyscard
> +    pyqrcode
> +    pycryptotools
> +    cbor2
> +  ];
> +
> +  nativeCheckInputs = [ ];
> +

```suggestion
```
