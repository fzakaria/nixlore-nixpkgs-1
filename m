From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-httpd: init at 0.11.0
Date: Fri, 21 Jun 2024 21:58:05 +0000
Message-ID: <321580.rc1649461235@nixpkgs.nixlore.dev>
In-Reply-To: <321580.patch.ff0671b1c457@nixpkgs.nixlore.dev>
References: <321580@nixpkgs.nixlore.dev> <321580.patch.ff0671b1c457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321580#discussion_r1649461235
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-httpd/package.nix b/pkgs/by-name/ra/radicle-httpd/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    # cargo.toml says MIT and asl20, LICENSE file says GPL3
> +    license = with lib.licenses; [
> +      gpl3Only
> +      mit
> +      asl20
> +    ];
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ gador ];

```suggestion
    maintainers = with lib.maintainers; [ gador lorenzleutgeb ];
```

Feel free to add me if you like. That way we can get "approved by maintainer" by mutually reviewing our PRs.
