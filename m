From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_python39Packages.bsddb3,python312Packages.berke?= =?utf-8?q?leydb,_gramps,_exaile:_mark_broken_from_Pyt=E2=80=A6?=
Date: Mon, 27 May 2024 22:02:31 +0000
Message-ID: <311198.rc1616409568@nixpkgs.nixlore.dev>
In-Reply-To: <311198.patch.92fd43bd759a@nixpkgs.nixlore.dev>
References: <311198@nixpkgs.nixlore.dev> <311198.patch.92fd43bd759a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311198#discussion_r1616409568
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gramps/default.nix b/pkgs/applications/misc/gramps/default.nix
> @@ -1,26 +1,27 @@
> [...]
> +  graphviz,
> +  enableGhostscript ? true,
> +  ghostscript,
>  }:
>  
>  let
> -  inherit (pythonPackages) buildPythonApplication pythonOlder;
> +  inherit (pythonPackages) buildPythonApplication pythonOlder pythonAtLeast;

```suggestion
  inherit (pythonPackages) buildPythonApplication pythonOlder;
```

Not used anymore
