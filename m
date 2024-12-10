From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.craft-archives: 2.0.0 -> 2.0.2
Date: Tue, 10 Dec 2024 18:15:22 +0000
Message-ID: <363994.rc1878600904@nixpkgs.nixlore.dev>
In-Reply-To: <363994.patch.800a740ea843@nixpkgs.nixlore.dev>
References: <363994@nixpkgs.nixlore.dev> <363994.patch.800a740ea843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363994#discussion_r1878600904
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/craft-archives/default.nix b/pkgs/development/python-modules/craft-archives/default.nix
> @@ -43,6 +44,7 @@ buildPythonPackage rec {
>      lazr-restfulclient
>      overrides
>      pydantic
> +    debian

```suggestion
    python-debian
```
Please rename this package to what it's called on PyPI.
