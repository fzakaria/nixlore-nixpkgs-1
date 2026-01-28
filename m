From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Camshark
Date: Wed, 28 Jan 2026 16:38:59 +0000
Message-ID: <408455.rc2737518008@nixpkgs.nixlore.dev>
In-Reply-To: <408455.patch.75cf1ea81a96@nixpkgs.nixlore.dev>
References: <408455@nixpkgs.nixlore.dev> <408455.patch.75cf1ea81a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408455#discussion_r2737518008
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pixutils/default.nix b/pkgs/development/python-modules/pixutils/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pixutils";
> +  version = "0-unstable-2025-05-01";
> +
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
