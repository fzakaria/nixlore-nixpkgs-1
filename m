From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.configshell: change format to pyproject
Date: Mon, 17 Feb 2025 21:19:51 +0000
Message-ID: <382932.rc1958781266@nixpkgs.nixlore.dev>
In-Reply-To: <382932.patch.bd383c46aadf@nixpkgs.nixlore.dev>
References: <382932@nixpkgs.nixlore.dev> <382932.patch.bd383c46aadf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382932#discussion_r1958781266
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/configshell/default.nix b/pkgs/development/python-modules/configshell/default.nix
> @@ -5,12 +5,14 @@
> [...]
> +  hatch-vcs,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "configshell";
>    version = "2.0.0";
> -  format = "setuptools";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
