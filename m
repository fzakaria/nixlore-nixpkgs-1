From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrsh: init at 0.143
Date: Fri, 28 Feb 2025 13:38:47 +0000
Message-ID: <375328.rc1975425480@nixpkgs.nixlore.dev>
In-Reply-To: <375328.patch.75507ec6f8c4@nixpkgs.nixlore.dev>
References: <375328@nixpkgs.nixlore.dev> <375328.patch.75507ec6f8c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375328#discussion_r1975425480
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrsh/package.nix b/pkgs/by-name/xr/xrsh/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  python3Packages,
> +  openssl,
> +  lib,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "xrsh";
> +  version = "0.143-unstable-2025-02-21";

https://codeberg.org/xrsh/xrsh/commit/5d6e9f4615e57f01ba0859000d90f4f162a06653 is from today:
```suggestion
  version = "0.143-unstable-2025-02-28";
```

Please update the commit title as well:
```
xrsh: init at 0.143-unstable-2025-02-28
```
