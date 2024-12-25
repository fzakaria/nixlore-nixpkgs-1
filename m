From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackbeard: init at 0-unstable-2024-01-02
Date: Wed, 25 Dec 2024 03:36:03 +0000
Message-ID: <367910.rc1897076701@nixpkgs.nixlore.dev>
In-Reply-To: <367910.patch.82f89e0474d2@nixpkgs.nixlore.dev>
References: <367910@nixpkgs.nixlore.dev> <367910.patch.82f89e0474d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367910#discussion_r1897076701
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blackbeard/package.nix b/pkgs/by-name/bl/blackbeard/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/matheusfillipe/blackbeard/";
> +    maintainers = with lib.maintainers; [ bot-wxt1221 ];
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.unix;
> +    description = "Go written Api and cli that scrapes content from video providers";

Proper capitalization & grammar, please

```suggestion
    description = "API and CLI written in Go that scrapes content from video providers";
```
