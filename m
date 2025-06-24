From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "electron-cash: remove" (partially)
Date: Tue, 24 Jun 2025 22:31:47 +0000
Message-ID: <419708.rc2165055690@nixpkgs.nixlore.dev>
In-Reply-To: <419708.patch.0ccdb32d4f63@nixpkgs.nixlore.dev>
References: <419708@nixpkgs.nixlore.dev> <419708.patch.0ccdb32d4f63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419708#discussion_r2165055690
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/electron-cash/package.nix b/pkgs/by-name/el/electron-cash/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    owner = "Electron-Cash";
> +    repo = "Electron-Cash";
> +    tag = version;
> +    sha256 = "sha256-hqaPxetS6JONvlRMjNonXUGFpdmnuadD00gcPzY07x0=";
> +  };
> +
> +  build-system = with python3Packages; [
> +    cython

```suggestion
    cython
    setuptools
```
