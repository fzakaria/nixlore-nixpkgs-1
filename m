From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pytmx: 3.31 -> 3.32
Date: Tue, 13 Feb 2024 22:33:08 +0000
Message-ID: <288668.rc1488668346@nixpkgs.nixlore.dev>
In-Reply-To: <288668.patch.df001468e892@nixpkgs.nixlore.dev>
References: <288668@nixpkgs.nixlore.dev> <288668.patch.df001468e892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288668#discussion_r1488668346
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytmx/default.nix b/pkgs/development/python-modules/pytmx/default.nix
> @@ -37,6 +41,7 @@ buildPythonPackage rec {
>  
>    nativeCheckInputs = [
>      pytestCheckHook
> +    setuptools-scm

should be in `nativeBuildInputs`
