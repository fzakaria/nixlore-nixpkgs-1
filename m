From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-pytss: migrate to by-name
Date: Wed, 23 Oct 2024 09:27:08 +0000
Message-ID: <350656.rc1812327801@nixpkgs.nixlore.dev>
In-Reply-To: <350656.patch.5164ab55b6f0@nixpkgs.nixlore.dev>
References: <350656@nixpkgs.nixlore.dev> <350656.patch.5164ab55b6f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350656#discussion_r1812327801
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpm2-pytss/package.nix b/pkgs/by-name/tp/tpm2-pytss/package.nix
> @@ -2,24 +2,22 @@
> [...]
> +  inherit (python3Packages)
> +    buildPythonPackage
> +    pythonOlder
> +    pytestCheckHook
> +    setuptools-scm
> +    ;
>  in
>  buildPythonPackage rec {

```suggestion
buildPythonApplication rec {
```
