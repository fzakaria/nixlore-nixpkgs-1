From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyobjc-core: init at 10.3.1
Date: Thu, 12 Sep 2024 14:04:34 +0000
Message-ID: <336801.rc1756942868@nixpkgs.nixlore.dev>
In-Reply-To: <336801.rc1730349280@nixpkgs.nixlore.dev>
References: <336801@nixpkgs.nixlore.dev> <336801.rc1730349280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336801#discussion_r1756942868
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-core/default.nix b/pkgs/development/python-modules/pyobjc-core/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +  # pyobjc-core> Ran 4600 tests in 273.830s
> +  # pyobjc-core> FAILED (failures=3, errors=25, skipped=4, expected failures=3, unexpected successes=1)
> +  # pyobjc-core> SUMMARY: {'count': 4600, 'fails': 3, 'errors': 25, 'xfails': 3, 'xpass': 0, 'skip': 4}
> +  # pyobjc-core> error: some tests failed
> +  #
> +  # ZZZ: Sorted out the issues with tests and put them in prePatch
> +  checkPhase = ''
> +    python3 setup.py test

I did not manage to do that, looking into the actual code, the author of the package did some extra stuff to bootstrap unittest
