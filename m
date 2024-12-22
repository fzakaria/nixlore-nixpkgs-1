From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.easee: init at 0.9.67
Date: Sun, 22 Dec 2024 16:37:35 +0000
Message-ID: <367381.rc1894989359@nixpkgs.nixlore.dev>
In-Reply-To: <367381@nixpkgs.nixlore.dev>
References: <367381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367381#discussion_r1894989359
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysignalr/default.nix b/pkgs/development/python-modules/pysignalr/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  orjson,
> +  websockets,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pysignalr";
> +  version = "1.1.0";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
