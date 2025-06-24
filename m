From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "electron-cash: remove" (partially)
Date: Tue, 24 Jun 2025 22:31:40 +0000
Message-ID: <419708.rc2165055494@nixpkgs.nixlore.dev>
In-Reply-To: <419708.patch.0ccdb32d4f63@nixpkgs.nixlore.dev>
References: <419708@nixpkgs.nixlore.dev> <419708.patch.0ccdb32d4f63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419708#discussion_r2165055494
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/electron-cash/package.nix b/pkgs/by-name/el/electron-cash/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  python3Packages,
> +  qt5,
> +  secp256k1,
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "electron-cash";
> +  version = "4.4.2";

```suggestion
  version = "4.4.2";
  pyproject = true;
```
