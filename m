From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mlflow: add `setuptools` to `propagatedBuildInputs`
Date: Wed, 31 Jul 2024 19:33:43 +0000
Message-ID: <330747.c2261283872@nixpkgs.nixlore.dev>
In-Reply-To: <330747@nixpkgs.nixlore.dev>
References: <330747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330747#issuecomment-2261283872
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RomeoV Please, fix the commit message to comply with:

https://github.com/NixOS/nixpkgs/tree/master/pkgs#commit-conventions

Notice, the 'top-level' part should match how we build with `nix build`.

For example: `python312Packages.mlflow: add setuptools to propagatedBuildInputs`

Which Python version are you trying to fix specifically?

With same changes you have proposed, at master, I was able to build (but I did not test):
> .#python312Packages.mlflow
> .#python311Packages.mlflow
> .#python310Packages.mlflow

Certify to rebase your commit onto master.

- `python313Packages.mlflow` errors at `python313Packages.cython`: 
  ![image](https://github.com/user-attachments/assets/6194f3f6-c2d7-4712-90a6-dcbb5ad66c98)
