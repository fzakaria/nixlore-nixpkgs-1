From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikit-network: init at 0.33.0
Date: Wed, 21 Aug 2024 13:02:27 +0000
Message-ID: <336136.rc1725016361@nixpkgs.nixlore.dev>
In-Reply-To: <336136.rc1724718672@nixpkgs.nixlore.dev>
References: <336136@nixpkgs.nixlore.dev> <336136.rc1724718672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336136#discussion_r1725016361
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-network/default.nix b/pkgs/development/python-modules/scikit-network/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  '';
> +
> +  build-system = [
> +    cython
> +    setuptools
> +    numpy
> +    scipy
> +    pytest-runner

We do not need `pytest-runner` because we run tests using `pytestCheckHook`.

> Setup scripts can use pytest-runner to add setup.py test support for pytest runner.
https://pypi.org/project/pytest-runner/
