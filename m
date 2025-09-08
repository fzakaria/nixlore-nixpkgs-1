From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Mon, 08 Sep 2025 19:13:33 +0000
Message-ID: <415184.rc2331143291@nixpkgs.nixlore.dev>
In-Reply-To: <415184.r3197815230@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev> <415184.r3197815230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2331143291
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cypari/default.nix b/pkgs/development/python-modules/cypari/default.nix
> @@ -38,12 +40,23 @@ buildPythonPackage rec {
> [...]
> +  ];
> +
>    postPatch = ''
>      substituteInPlace ./setup.py \
>        --replace-fail "/bin/bash" "${lib.getExe bash}"
>      # final character is stripped from PARI error messages for some reason
>      substituteInPlace ./cypari/handle_error.pyx \
>        --replace-fail "not a function in function call" "not a function in function cal"

```suggestion
```
Somehow this weird issue went away.
