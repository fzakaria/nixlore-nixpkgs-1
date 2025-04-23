From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rt-tests: add cross compilation support
Date: Wed, 23 Apr 2025 16:23:15 +0000
Message-ID: <401020.rc2056430595@nixpkgs.nixlore.dev>
In-Reply-To: <401020.patch.4387e23ef357@nixpkgs.nixlore.dev>
References: <401020@nixpkgs.nixlore.dev> <401020.patch.4387e23ef357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401020#discussion_r2056430595
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rt-tests/package.nix b/pkgs/by-name/rt/rt-tests/package.nix
> @@ -16,7 +17,10 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-iBpd7K9VpvUH5wXBKypyQl8NAHN3Om5/PcoJ8RH37mI=";
>    };
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  nativeBuildInputs = [
> +    makeWrapper
> +    gcc
> +  ];

```suggestion
  nativeBuildInputs = [ makeWrapper ];
```
