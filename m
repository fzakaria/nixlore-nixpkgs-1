From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.easee: init at 0.9.67
Date: Sun, 22 Dec 2024 16:37:17 +0000
Message-ID: <367381.rc1894989294@nixpkgs.nixlore.dev>
In-Reply-To: <367381.patch.18f8ad2a1f3a@nixpkgs.nixlore.dev>
References: <367381@nixpkgs.nixlore.dev> <367381.patch.18f8ad2a1f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367381#discussion_r1894989294
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyeasee/default.nix b/pkgs/development/python-modules/pyeasee/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  aioresponses,
> +  aiohttp,
> +  pysignalr,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyeasee";
> +  version = "0.8.11";

```suggestion
  version = "0.8.11";
  pyproject = true;
```

and set up `build-system = [ setuptools ]`.
