From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flent: fix build
Date: Sun, 27 Oct 2024 09:44:35 +0000
Message-ID: <351169.rc1818024873@nixpkgs.nixlore.dev>
In-Reply-To: <351169.patch.254ddffa98fe@nixpkgs.nixlore.dev>
References: <351169@nixpkgs.nixlore.dev> <351169.patch.254ddffa98fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351169#discussion_r1818024873
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flent/package.nix b/pkgs/by-name/fl/flent/package.nix
> @@ -1,55 +1,65 @@
> [...]
>      procps
> -    python.pkgs.matplotlib
> -    python.pkgs.pyqt5
> -    python.pkgs.qtpy
> +    python3.pkgs.matplotlib
> +    python3.pkgs.pyqt5
> +    python3.pkgs.qtpy
>    ];

```suggestion
  dependencies = with python3Packages; [
    matplotlib
    pyqt5
    qtpy
  ];
```
