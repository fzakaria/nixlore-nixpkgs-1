From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pokemon-colorscripts: init at unstable-2025-06-25
Date: Thu, 26 Jun 2025 23:07:37 +0000
Message-ID: <420096.rc2170208933@nixpkgs.nixlore.dev>
In-Reply-To: <420096.patch.50b161682b3a@nixpkgs.nixlore.dev>
References: <420096@nixpkgs.nixlore.dev> <420096.patch.50b161682b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420096#discussion_r2170208933
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pokemon-colorscripts/package.nix b/pkgs/by-name/po/pokemon-colorscripts/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  lib,
> +  python3,
> +  stdenv,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "pokemon-colorscripts";
> +  version = "unstable-2025-06-25";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
```suggestion
  version = "0-unstable-2025-06-25";
```
