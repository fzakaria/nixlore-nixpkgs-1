From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.greatfet: add missing dependencies
Date: Tue, 30 Jul 2024 10:24:03 +0000
Message-ID: <331055.rc1696721937@nixpkgs.nixlore.dev>
In-Reply-To: <331055.patch.68d8d204b5f6@nixpkgs.nixlore.dev>
References: <331055@nixpkgs.nixlore.dev> <331055.patch.68d8d204b5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331055#discussion_r1696721937
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/greatfet/default.nix b/pkgs/development/python-modules/greatfet/default.nix
> @@ -20,15 +25,22 @@ buildPythonPackage rec {
>      sha256 = "sha256-AKpaJZJTzMY3IQXLvVnLWh3IHeGp759z6tvaBl28BHQ=";

```suggestion
    hash = "sha256-AKpaJZJTzMY3IQXLvVnLWh3IHeGp759z6tvaBl28BHQ=";
```
