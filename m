From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{kokoro, misaki}: init at 0-unstable-2025-06-16
Date: Sat, 21 Jun 2025 01:41:42 +0000
Message-ID: <417378.rc2159815247@nixpkgs.nixlore.dev>
In-Reply-To: <417378.patch.1bd1a4c5fa21@nixpkgs.nixlore.dev>
References: <417378@nixpkgs.nixlore.dev> <417378.patch.1bd1a4c5fa21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417378#discussion_r2159815247
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kokoro/default.nix b/pkgs/development/python-modules/kokoro/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  torch,
> +  transformers,
> +}:
> +
> +buildPythonPackage {
> +  pname = "kokoro";
> +  version = "0-unstable-2025-06-16";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
