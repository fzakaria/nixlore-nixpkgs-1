From: "oynqr" <oynqr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: support ista_ecotrend component
Date: Sat, 13 Jul 2024 08:50:20 +0000
Message-ID: <326492.rc1676788812@nixpkgs.nixlore.dev>
In-Reply-To: <326492.rc1676784221@nixpkgs.nixlore.dev>
References: <326492@nixpkgs.nixlore.dev> <326492.rc1676784221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326492#discussion_r1676788812
X-GitHub-Login: oynqr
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

Currently looking into how hard it would be to get `pyecotrend-ista` to use `pytest-datadir` instead of  `pytest-dataset`.
