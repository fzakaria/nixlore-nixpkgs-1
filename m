From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gprename: init at 20230429
Date: Mon, 01 Jan 2024 12:07:08 +0000
Message-ID: <277935.rc1439015836@nixpkgs.nixlore.dev>
In-Reply-To: <277935.patch.934dd380bf23@nixpkgs.nixlore.dev>
References: <277935@nixpkgs.nixlore.dev> <277935.patch.934dd380bf23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277935#discussion_r1439015836
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gprename/package.nix b/pkgs/by-name/gp/gprename/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  gtk3,
> +  gobject-introspection,
> +  pango,
> +  harfbuzz,
> +  gdk-pixbuf,
> +  at-spi2-atk,
> +}:
> +stdenv.mkDerivation (prev: {

```suggestion

stdenv.mkDerivation (finalAttrs: {
```

Let's keep it similar to existing code.
