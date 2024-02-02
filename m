From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyemvue: init at 0.18.0
Date: Fri, 02 Feb 2024 00:23:49 +0000
Message-ID: <278804.rc1475362953@nixpkgs.nixlore.dev>
In-Reply-To: <278804.patch.0740d47320a7@nixpkgs.nixlore.dev>
References: <278804@nixpkgs.nixlore.dev> <278804.patch.0740d47320a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278804#discussion_r1475362953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyemvue/default.nix b/pkgs/development/python-modules/pyemvue/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, pycognito
> +, typing-extensions
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyemvue";
> +  version = "0.18.0";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```

we changed that slightly recently but behind the backs it functions the same
