From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pylint: 2.17.5 -> 3.0.1, python311Packages.astroid: 2.15.6 -> 3.0.1, nbqa: 1.7.0 -> 1.7.1
Date: Sat, 02 Dec 2023 01:14:42 +0000
Message-ID: <269847.rc1412692950@nixpkgs.nixlore.dev>
In-Reply-To: <269847.patch.7d15745cc73a@nixpkgs.nixlore.dev>
References: <269847@nixpkgs.nixlore.dev> <269847.patch.7d15745cc73a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269847#discussion_r1412692950
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylint/default.nix b/pkgs/development/python-modules/pylint/default.nix
> @@ -24,32 +23,18 @@
> [...]
> -      url = "https://github.com/pylint-dev/pylint/commit/a0ac282d6f8df381cc04adc0a753bec66fc4db63.patch";
> -      hash = "sha256-15O72LE2WQK590htNc3jghdbVoGLHUIngERDpqT8pK8=";
> -    })
> -  ];
> -
>    nativeBuildInputs = [
>      setuptools
>      wheel

```suggestion
```
