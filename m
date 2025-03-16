From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.plyara: add pytestCheckHook and source from GitHub
Date: Sun, 16 Mar 2025 13:22:42 +0000
Message-ID: <389653.rc1997611652@nixpkgs.nixlore.dev>
In-Reply-To: <389653.patch.165b81083d4a@nixpkgs.nixlore.dev>
References: <389653@nixpkgs.nixlore.dev> <389653.patch.165b81083d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389653#discussion_r1997611652
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plyara/default.nix b/pkgs/development/python-modules/plyara/default.nix
> @@ -25,17 +33,31 @@ buildPythonPackage rec {
>  
>    dependencies = [
>      ply
> +    pycodestyle
> +    pydocstyle
> +    pyflakes
> +    coverage

--> `nativeCheckInputs`

They are not required at runtime.
