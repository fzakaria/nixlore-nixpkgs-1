From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.nose: fix, use pep517 builder
Date: Tue, 09 Jul 2024 21:07:56 +0000
Message-ID: <325935.rc1671241625@nixpkgs.nixlore.dev>
In-Reply-To: <325935.patch.8cddfc18c0be@nixpkgs.nixlore.dev>
References: <325935@nixpkgs.nixlore.dev> <325935.patch.8cddfc18c0be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325935#discussion_r1671241625
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nose/default.nix b/pkgs/development/python-modules/nose/default.nix
> @@ -14,14 +13,16 @@ buildPythonPackage rec {
>    format = "setuptools";

```suggestion
  pyproject = true;
```
and add `setuptools` to `build-system`
