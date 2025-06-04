From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bagit: 1.8.1 -> 1.9b2
Date: Wed, 04 Jun 2025 22:25:12 +0000
Message-ID: <413903.rc2127540117@nixpkgs.nixlore.dev>
In-Reply-To: <413903.patch.27145333ab14@nixpkgs.nixlore.dev>
References: <413903@nixpkgs.nixlore.dev> <413903.patch.27145333ab14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413903#discussion_r2127540117
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bagit/default.nix b/pkgs/development/python-modules/bagit/default.nix
> @@ -10,14 +10,14 @@
> [...]
>      owner = "LibraryOfCongress";
>      repo = "bagit-python";
>      rev = "v${version}";
> -    hash = "sha256-t01P7MPWgOrktuW2zF0TIzt6u/jkLmrpD2OnqawhJaI=";
> +    hash = "sha256-IkRMsCrtX8nS0nrxs5B9csMq1YrI75QLDuT8eTPILkw=";
>    };
>  
>    nativeBuildInputs = [

```
  build-system = [
    setuptools
    setuptools-scm
  ];
```
