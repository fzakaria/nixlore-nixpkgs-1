From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.grain: skip failing test
Date: Sat, 12 Dec 2026 12:59:37 +0000
Message-ID: <600757.rc4898593408@nixpkgs.nixlore.dev>
In-Reply-To: <600757.patch.8ea9e7a38920@nixpkgs.nixlore.dev>
References: <600757@nixpkgs.nixlore.dev> <600757.patch.8ea9e7a38920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600757#discussion_r4898593408
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212125937.3mj-l6jO94N1eyjjEHd6_E7Q7JAWbvKjp3wFLQGzpbo@z>

> diff --git a/pkgs/development/python-modules/grain/default.nix b/pkgs/development/python-modules/grain/default.nix
> @@ -99,9 +99,12 @@ buildPythonPackage (finalAttrs: {
>      # Requires tensorflow
>      "${placeholder "out"}/${python.sitePackages}/grain/_src/core/tf_import_smoke_test.py"
>    ];
> +  # these tests should fail

```suggestion

```
not really informative
