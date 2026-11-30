From: "Bohreromir" <Bohreromir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] artisan: build from source
Date: Mon, 30 Nov 2026 09:25:56 +0000
Message-ID: <405028.rc4737127544@nixpkgs.nixlore.dev>
In-Reply-To: <405028.rc4708730710@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev> <405028.rc4708730710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028#discussion_r4737127544
X-GitHub-Login: Bohreromir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-statemachine/default.nix b/pkgs/development/python-modules/python-statemachine/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "python-statemachine";
> +  version = "3.0.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {

- python-statemachine is dropped from this PR as its already in master
- `wquantiles` and `pyfulgur` are now fetched from GitHub.
- `yoctopuce` stays on PyPI: https://github.com/yoctopuce/yoctolib_python on GitHub only contains the source without any build files.
- `phidget22` has to stay on PyPI as they dont publish there python binding source code
