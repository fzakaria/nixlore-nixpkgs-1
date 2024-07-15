From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pastescript: remove nose dependency
Date: Mon, 15 Jul 2024 09:38:12 +0000
Message-ID: <327246.rc1677559731@nixpkgs.nixlore.dev>
In-Reply-To: <327246.patch.e426922e8162@nixpkgs.nixlore.dev>
References: <327246@nixpkgs.nixlore.dev> <327246.patch.e426922e8162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327246#discussion_r1677559731
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pastescript/default.nix b/pkgs/development/python-modules/pastescript/default.nix
> @@ -33,10 +34,7 @@ buildPythonPackage rec {
>    # test suite seems to unset PYTHONPATH
>    doCheck = false;
>  
> -  nativeCheckInputs = [
> -    nose
> -    pytestCheckHook
> -  ];
> +  nativeCheckInputs = [ pytestCheckHook ];

The tests are still broken, I guess?
