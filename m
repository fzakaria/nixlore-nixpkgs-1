From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.tabula-py: 2.8.1 -> 2.8.2; fix build
Date: Tue, 07 Nov 2023 21:36:22 +0000
Message-ID: <265993.rc1385614792@nixpkgs.nixlore.dev>
In-Reply-To: <265993.patch.6f6adb0b8408@nixpkgs.nixlore.dev>
References: <265993@nixpkgs.nixlore.dev> <265993.patch.6f6adb0b8408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265993#discussion_r1385614792
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tabula-py/default.nix b/pkgs/development/python-modules/tabula-py/default.nix
> @@ -39,11 +36,15 @@ buildPythonPackage rec {
>      setuptools-scm

Add setuptools, as you're currently relying on setuptools-scm propagating it.

https://github.com/chezou/tabula-py/blob/v2.8.2/pyproject.toml#L2
