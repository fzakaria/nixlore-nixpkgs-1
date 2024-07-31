From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.cron-descriptor: update, add pypaHooks, drop "setup.py test"
Date: Wed, 31 Jul 2024 11:06:51 +0000
Message-ID: <331241.rc1698326423@nixpkgs.nixlore.dev>
In-Reply-To: <331241.patch.8abc62ae0c06@nixpkgs.nixlore.dev>
References: <331241@nixpkgs.nixlore.dev> <331241.patch.8abc62ae0c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331241#discussion_r1698326423
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cron-descriptor/default.nix b/pkgs/development/python-modules/cron-descriptor/default.nix
> @@ -1,32 +1,34 @@
> [...]
> +  buildPythonPackage,
> +  unittestCheckHook,
>    mock,
> +  setuptools,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "cron_descriptor";

```suggestion
  pname = "cron-descriptor";
```

The `pname` should be normalized like that.
