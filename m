From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.dreame-vacuum: init at 1.0.4, python312Packages.py-mini-racer: init at 0.6.0
Date: Mon, 13 Jan 2025 12:38:41 +0000
Message-ID: <356473.rc1913129477@nixpkgs.nixlore.dev>
In-Reply-To: <356473.patch.6673bc0dd1d3@nixpkgs.nixlore.dev>
References: <356473@nixpkgs.nixlore.dev> <356473.patch.6673bc0dd1d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356473#discussion_r1913129477
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-mini-racer/default.nix b/pkgs/development/python-modules/py-mini-racer/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "py-mini-racer";
> +  version = "0.6.0";

```suggestion
  version = "0.6.0";
  pyproject = true;
```

and configure `build-system`.
