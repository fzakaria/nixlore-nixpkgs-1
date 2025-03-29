From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.textnets: 0.9.5 -> 0.10.3
Date: Sat, 29 Mar 2025 22:44:36 +0000
Message-ID: <393993.rc2019994260@nixpkgs.nixlore.dev>
In-Reply-To: <393993.patch.238c85347143@nixpkgs.nixlore.dev>
References: <393993@nixpkgs.nixlore.dev> <393993.patch.238c85347143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393993#discussion_r2019994260
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textnets/default.nix b/pkgs/development/python-modules/textnets/default.nix
> @@ -78,20 +76,6 @@ buildPythonPackage rec {
>      rm -r textnets
>    '';

```suggestion

  __darwinAllowLocalNetworking = true;

```
Can you try adding this please? It might fix the tests on darwin.
