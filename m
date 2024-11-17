From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.term-image: fix build
Date: Sun, 17 Nov 2024 10:27:34 +0000
Message-ID: <356680.rc1845401124@nixpkgs.nixlore.dev>
In-Reply-To: <356680.patch.927846eeff54@nixpkgs.nixlore.dev>
References: <356680@nixpkgs.nixlore.dev> <356680.patch.927846eeff54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356680#discussion_r1845401124
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/term-image/default.nix b/pkgs/development/python-modules/term-image/default.nix
> @@ -35,6 +35,12 @@ buildPythonPackage rec {
>      urwid = [ urwid ];
>    };
>  
> +  nativeBuildInputs = [
> +    pythonRelaxDepsHook
> +  ];

`pythonRelaxDepsHook` is available by default.

```suggestion
  nativeBuildInputs = [
    pythonRelaxDepsHook
  ];
```
