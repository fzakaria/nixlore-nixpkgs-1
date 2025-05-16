From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.cirq: 1.4.1-unstable-2024-09-21 -> 1.5.0
Date: Fri, 16 May 2025 22:01:37 +0000
Message-ID: <407718.rc2093722419@nixpkgs.nixlore.dev>
In-Reply-To: <407718.rc2093696011@nixpkgs.nixlore.dev>
References: <407718@nixpkgs.nixlore.dev> <407718.rc2093696011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407718#discussion_r2093722419
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cirq-rigetti/default.nix b/pkgs/development/python-modules/cirq-rigetti/default.nix
> @@ -1,46 +1,41 @@
> [...]
> -  ];
> -
> -  nativeCheckInputs = [ pytestCheckHook ];
> -
> -  disabledTestPaths = [
> -    # No need to test the version number
> -    "cirq_rigetti/_version_test.py"
> +    numpy_1

If necessary, use `fetchFromGitHub` directly rather than inheriting `src`.
