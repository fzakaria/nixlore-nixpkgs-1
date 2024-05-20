From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgbrd-grabber: 7.10.0 -> 7.12.2
Date: Mon, 20 May 2024 22:47:33 +0000
Message-ID: <312447.rc1607367909@nixpkgs.nixlore.dev>
In-Reply-To: <312447.patch.31c78cbfe6e2@nixpkgs.nixlore.dev>
References: <312447@nixpkgs.nixlore.dev> <312447.patch.31c78cbfe6e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312447#discussion_r1607367909
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imgbrd-grabber/package.nix b/pkgs/by-name/im/imgbrd-grabber/package.nix
> @@ -1,77 +1,72 @@
> [...]
> +  libpulseaudio,
> +  openssl,
> +  rsync,
> +  typescript,
> +  qt6,
>  }:
> -
>  stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
