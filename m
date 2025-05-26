From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burp: backport fix for resuming backups
Date: Mon, 26 May 2025 14:30:22 +0000
Message-ID: <411120.rc2107467297@nixpkgs.nixlore.dev>
In-Reply-To: <411120.patch.c41d67c5a938@nixpkgs.nixlore.dev>
References: <411120@nixpkgs.nixlore.dev> <411120.patch.c41d67c5a938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411120#discussion_r2107467297
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/burp/package.nix b/pkgs/by-name/bu/burp/package.nix
> @@ -21,15 +21,21 @@ stdenv.mkDerivation rec {
> [...]
>  
>    patches = [
>      # Pull upstream fix for ncurses-6.3 support
>      (fetchpatch {
>        name = "ncurses-6.3.patch";
>        url = "https://github.com/grke/burp/commit/1d6c931af7c11f164cf7ad3479781e8f03413496.patch";
> -      sha256 = "14sfbfahlankz3xg6v10i8fnmpnmqpp73q9xm0l0hnjh25igv6bl";
> +      hash = "sha256-dJn9YhFQWggoqD3hce7F1d5qHYogbPP6+NMqCpVbTpM=";

(Note: hash is not changed)

```
=> nix hash convert --to sri --hash-algo sha256 14sfbfahlankz3xg6v10i8fnmpnmqpp73q9xm0l0hnjh25igv6bl
sha256-dJn9YhFQWggoqD3hce7F1d5qHYogbPP6+NMqCpVbTpM=
```
