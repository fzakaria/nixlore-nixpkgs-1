From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add aiosonic and onecache dependency
Date: Sun, 11 Aug 2024 06:59:08 +0000
Message-ID: <332808.rc1712921982@nixpkgs.nixlore.dev>
In-Reply-To: <332808.patch.e7c47c701bdd@nixpkgs.nixlore.dev>
References: <332808@nixpkgs.nixlore.dev> <332808.patch.e7c47c701bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332808#discussion_r1712921982
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosonic/default.nix b/pkgs/development/python-modules/aiosonic/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "aiosonic";
> +  version = "0.20.1";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.8";

  __darwinAllowLocalNetworking = true;

```
