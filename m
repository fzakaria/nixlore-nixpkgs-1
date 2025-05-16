From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.cirq: 1.4.1-unstable-2024-09-21 -> 1.5.0
Date: Fri, 16 May 2025 22:14:18 +0000
Message-ID: <407718.rc2093731384@nixpkgs.nixlore.dev>
In-Reply-To: <407718.rc2093696011@nixpkgs.nixlore.dev>
References: <407718@nixpkgs.nixlore.dev> <407718.rc2093696011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407718#discussion_r2093731384
X-GitHub-Login: sarahec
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

Based on https://github.com/quantumlib/Cirq/blob/main/cirq-rigetti/cirq_rigetti/deprecation.py, the actual deprecation deadline is 1.6.0. So I'm backing out to building this component as usual.
