From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpaper: 1.1.28 -> 1.1.29
Date: Sun, 21 Jan 2024 07:53:09 +0000
Message-ID: <282475.rc1460742571@nixpkgs.nixlore.dev>
In-Reply-To: <282475.patch.43e56a88df43@nixpkgs.nixlore.dev>
References: <282475@nixpkgs.nixlore.dev> <282475.patch.43e56a88df43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282475#discussion_r1460742571
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpaper/default.nix b/pkgs/development/libraries/libpaper/default.nix
> @@ -1,12 +1,12 @@
> [...]
> -  version = "1.1.28";
> +  version = "1.1.29";
>    pname = "libpaper";
>  
>    src = fetchurl {
>      url = "mirror://debian/pool/main/libp/libpaper/libpaper_${version}.tar.gz";
> -    sha256 = "sha256-yLuUbsk9PCxyu7HXJX6QFyoipEoHoH+2uAKluyyV/dw=";
> +    sha256 = "sha256-JjMOIemjEkZY1RX9hQsM3lRv9C2JsllqUmTF8Wd/BUc=";

```suggestion
    hash = "sha256-JjMOIemjEkZY1RX9hQsM3lRv9C2JsllqUmTF8Wd/BUc=";
```
