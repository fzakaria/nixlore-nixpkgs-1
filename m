From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rollo-x1038: init at 1.8.4
Date: Sun, 13 Jul 2025 16:39:57 +0000
Message-ID: <424852.rc2203461012@nixpkgs.nixlore.dev>
In-Reply-To: <424852.patch.de755158d93d@nixpkgs.nixlore.dev>
References: <424852@nixpkgs.nixlore.dev> <424852.patch.de755158d93d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424852#discussion_r2203461012
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rollo-x1038/package.nix b/pkgs/by-name/ro/rollo-x1038/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  lib,
> +}:
> +
> +stdenv.mkDerivation {
> +  name = "rollo-x1038";
> +  version = "1.8.4";
> +  src = fetchTarball {
> +    url = "https://rollo-main.b-cdn.net/driver-dl/linux/rollo-cups-driver-1.8.4.tar.gz";

like here
```suggestion
    url = "https://rollo-main.b-cdn.net/driver-dl/linux/rollo-cups-driver-${finalAttrs.version}.tar.gz";
```
