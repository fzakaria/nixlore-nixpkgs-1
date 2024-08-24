From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hxtools: init at 2023122
Date: Sat, 24 Aug 2024 16:57:40 +0000
Message-ID: <337016.rc1730042237@nixpkgs.nixlore.dev>
In-Reply-To: <337016.patch.348a1278d964@nixpkgs.nixlore.dev>
References: <337016@nixpkgs.nixlore.dev> <337016.patch.348a1278d964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337016#discussion_r1730042237
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hx/hxtools/package.nix b/pkgs/by-name/hx/hxtools/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "hxtools";
> +  version = "20231224";
> +
> +  src = fetchurl {
> +    url = "https://inai.de/files/hxtools/hxtools-${finalAttrs.version}.tar.zst";
> +    sha256 = "sha256-TyT9bsp9qqGKQsSyWCfd2lH8ULjqJ5puMTw2TgWHV5c=";

```suggestion
    hash = "sha256-TyT9bsp9qqGKQsSyWCfd2lH8ULjqJ5puMTw2TgWHV5c=";
```
