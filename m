From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpi-pytest: 2025.5.0 -> 2025.6.0
Date: Tue, 17 Jun 2025 23:35:22 +0000
Message-ID: <417422.rc2153334160@nixpkgs.nixlore.dev>
In-Reply-To: <417422.patch.0ca5e1c2b8bd@nixpkgs.nixlore.dev>
References: <417422@nixpkgs.nixlore.dev> <417422.patch.0ca5e1c2b8bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417422#discussion_r2153334160
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpi-pytest/default.nix b/pkgs/development/python-modules/mpi-pytest/default.nix
> @@ -46,7 +46,7 @@ buildPythonPackage rec {
>      homepage = "https://github.com/firedrakeproject/mpi-pytest";
>      description = "Pytest plugin that lets you run tests in parallel with MPI";
>      changelog = "https://github.com/firedrakeproject/mpi-pytest/releases/tag/${src.tag}";
> -    license = lib.licenses.gpl3Only;
> +    license = lib.licenses.lgpl2Plus;

```suggestion
    license = lib.licenses.lgpl3Plus;
```
