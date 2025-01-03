From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffizer: init at 2.13.1
Date: Fri, 03 Jan 2025 13:16:06 +0000
Message-ID: <370378.rc1901776323@nixpkgs.nixlore.dev>
In-Reply-To: <370378.patch.377ca5c199d2@nixpkgs.nixlore.dev>
References: <370378@nixpkgs.nixlore.dev> <370378.patch.377ca5c199d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370378#discussion_r1901776323
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffizer/package.nix b/pkgs/by-name/ff/ffizer/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.Security
> +    ];
> +
> +  env = {
> +    OPENSSL_NO_VENDOR = true;
> +  };

```suggestion
  env.OPENSSL_NO_VENDOR = true;
```
