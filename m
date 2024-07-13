From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: support ista_ecotrend component
Date: Sat, 13 Jul 2024 08:17:58 +0000
Message-ID: <326492.rc1676784221@nixpkgs.nixlore.dev>
In-Reply-To: <326492.r2176190880@nixpkgs.nixlore.dev>
References: <326492@nixpkgs.nixlore.dev> <326492.r2176190880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326492#discussion_r1676784221
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-dataset/default.nix b/pkgs/development/python-modules/pytest-dataset/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pytest-dataset";
> +  version = "0.3.2";
> +  pyproject = true;
> +
> +  src = fetchPypi {

If you want you can ask upstream to tag their releases.
