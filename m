From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] python312Packages.setuptools: 70.0.0 -> 72.1.0
Date: Tue, 30 Jul 2024 16:03:09 +0000
Message-ID: <331098.rc1697218842@nixpkgs.nixlore.dev>
In-Reply-To: <331098.patch.2c1f8a951d8a@nixpkgs.nixlore.dev>
References: <331098@nixpkgs.nixlore.dev> <331098.patch.2c1f8a951d8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331098#discussion_r1697218842
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glyphtools/default.nix b/pkgs/development/python-modules/glyphtools/default.nix
> @@ -26,11 +25,9 @@ buildPythonPackage rec {
>  
>    # A unit test suite does exist, but it only contains a dummy test that
>    # doesn't test anything. It does import the module though so we still run it.

```suggestion
  # A unit test suite does exist, but it only contains a dummy test that
  # doesn't test anything.
```
