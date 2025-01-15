From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astroterm: init at 1.0.4, maintainers: add da-luce
Date: Wed, 15 Jan 2025 17:28:57 +0000
Message-ID: <373316.rc1917074377@nixpkgs.nixlore.dev>
In-Reply-To: <373316.patch.ae625955d527@nixpkgs.nixlore.dev>
References: <373316@nixpkgs.nixlore.dev> <373316.patch.ae625955d527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373316#discussion_r1917074377
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astroterm/package.nix b/pkgs/by-name/as/astroterm/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  buildInputs = [
> +    argtable
> +    ncurses
> +  ];
> +
> +  postPatch = ''
> +    mkdir -p data
> +    cp ${finalAttrs.bsc5File} data/bsc5

```suggestion
    ln -s ${finalAttrs.bsc5File} data/bsc5
```
