From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.aocd-example-parser: 2023.12.20 -> 2024.12.25; python313Packages.aocd: fix build
Date: Mon, 17 Feb 2025 12:23:26 +0000
Message-ID: <381160.rc1958144218@nixpkgs.nixlore.dev>
In-Reply-To: <381160.patch.320ebb3f9657@nixpkgs.nixlore.dev>
References: <381160@nixpkgs.nixlore.dev> <381160.patch.320ebb3f9657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381160#discussion_r1958144218
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aocd/default.nix b/pkgs/development/python-modules/aocd/default.nix
> @@ -57,56 +58,22 @@ buildPythonPackage rec {
>      pytest-raisin
>      pytest-socket
>      pytestCheckHook
> +    pytest-cov

```suggestion
    pytest-cov-stub
```
