From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.analytics-python: init at 1.4.0
Date: Fri, 17 Nov 2023 01:51:03 +0000
Message-ID: <267949.rc1396581069@nixpkgs.nixlore.dev>
In-Reply-To: <267949.patch.326162798804@nixpkgs.nixlore.dev>
References: <267949@nixpkgs.nixlore.dev> <267949.patch.326162798804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267949#discussion_r1396581069
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/analytics-python/default.nix b/pkgs/development/python-modules/analytics-python/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, monotonic
> +, backoff
> +, python-dateutil
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "analytics-python";
> +  version = "1.4.0";

Could you please add `pyproject = true;`?
Then we need to add `setuptools` to `nativeBuildInputs`.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
