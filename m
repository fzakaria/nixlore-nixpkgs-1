From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] butler: init at 15.24.0
Date: Wed, 05 Feb 2025 06:39:57 +0000
Message-ID: <379452.rc1942320997@nixpkgs.nixlore.dev>
In-Reply-To: <379452.patch.b490d92cc706@nixpkgs.nixlore.dev>
References: <379452@nixpkgs.nixlore.dev> <379452.patch.b490d92cc706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379452#discussion_r1942320997
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/butler/package.nix b/pkgs/by-name/bu/butler/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  buildInputs =
> +    [
> +      pkgs.brotli
> +    ]
> +    ++ lib.optionals pkgs.stdenv.isDarwin [
> +      Cocoa
> +    ];

```suggestion
```
