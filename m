From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages: init nominal and dependencies
Date: Tue, 03 Jun 2025 23:45:43 +0000
Message-ID: <413747.rc2125130041@nixpkgs.nixlore.dev>
In-Reply-To: <413747.patch.4ad7d58513de@nixpkgs.nixlore.dev>
References: <413747@nixpkgs.nixlore.dev> <413747.patch.4ad7d58513de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413747#discussion_r2125130041
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/conjure-python-client/default.nix b/pkgs/development/python-modules/conjure-python-client/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +}:
> +buildPythonPackage rec {
> +  version = "2.13.0";
> +  name = "conjure-python-client";
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "conjure-python-client";
> +    sha256 = "sha256-35b8CCsZn9/SPUu96kOA8QFYoYr5KLOMsMjaTwssLJc=";

```suggestion
    hash = "sha256-35b8CCsZn9/SPUu96kOA8QFYoYr5KLOMsMjaTwssLJc=";
```
