From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dam: init at 0-unstable-2025-04-20
Date: Mon, 30 Jun 2025 18:57:06 +0000
Message-ID: <421263.rc2175699954@nixpkgs.nixlore.dev>
In-Reply-To: <421263.patch.d4f30bd00bb3@nixpkgs.nixlore.dev>
References: <421263@nixpkgs.nixlore.dev> <421263.patch.d4f30bd00bb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421263#discussion_r2175699954
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dam/package.nix b/pkgs/by-name/da/dam/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://codeberg.org/sewn/dam";
> +    description = "Dam is a itsy-bitsy dwm-esque bar for river";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ kkflt ];
> +    platforms = platforms.linux;
> +  };

```suggestion
  meta = {
    homepage = "https://codeberg.org/sewn/dam";
    description = "Itsy-bitsy dwm-esque bar for river";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ kkflt ];
    platforms = lib.platforms.linux;
  };
```
