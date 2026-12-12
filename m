From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.grain: skip failing test
Date: Sat, 12 Dec 2026 13:00:04 +0000
Message-ID: <600757.rc4898594587@nixpkgs.nixlore.dev>
In-Reply-To: <600757.patch.26c385030110@nixpkgs.nixlore.dev>
References: <600757@nixpkgs.nixlore.dev> <600757.patch.26c385030110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600757#discussion_r4898594587
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212130004.VBpbqy_UC--26Vol5fDEaa9fgreHZOMu0p_RY3FXoAk@z>

> diff --git a/pkgs/development/python-modules/grain/default.nix b/pkgs/development/python-modules/grain/default.nix
> @@ -99,9 +99,12 @@ buildPythonPackage (finalAttrs: {
>      # Requires tensorflow
>      "${placeholder "out"}/${python.sitePackages}/grain/_src/core/tf_import_smoke_test.py"
>    ];
> +  # these tests should fail
>    disabledTests = [
> -    # AssertionError: no logs of level INFO or higher triggered on root

Please add the error message, and eventually a link to a PR/issue upstream
