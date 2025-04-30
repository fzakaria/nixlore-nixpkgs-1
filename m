From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.highctidh: init at 1.0.2025051200
Date: Wed, 30 Apr 2025 08:57:28 +0000
Message-ID: <402850.rc2068206226@nixpkgs.nixlore.dev>
In-Reply-To: <402850.patch.48ad608c3b41@nixpkgs.nixlore.dev>
References: <402850@nixpkgs.nixlore.dev> <402850.patch.48ad608c3b41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402850#discussion_r2068206226
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/highctidh/default.nix b/pkgs/development/python-modules/highctidh/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  lib,
> +  buildPythonPackage,
> +  setuptools,
> +  pytestCheckHook,
> +  fetchgit,
> +}:
> +buildPythonPackage rec {
> +  pname = "python3Packages.highctidh";

When I suggested changing the commit and PR names, I didn't mean to change the `pname` as well. Please revert this:

```suggestion
  pname = "highctidh";
```
