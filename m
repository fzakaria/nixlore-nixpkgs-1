From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nixpkgs-updaters-library: init at 1.0.2
Date: Mon, 27 Jan 2025 10:24:08 +0000
Message-ID: <376386.rc1930292818@nixpkgs.nixlore.dev>
In-Reply-To: <376386@nixpkgs.nixlore.dev>
References: <376386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376386#discussion_r1930292818
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nupd/default.nix b/pkgs/development/python-modules/nupd/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  aioresponses,
> +  pytest-asyncio,
> +  pytest-cov-stub,
> +  pytest-mock,
> +}:
> +buildPythonPackage rec {
> +  pname = "nixpkgs-updaters-library";
> +  version = "0.1.0";

That tag seems to have vanished.

```suggestion
  version = "1.0.0";
```
