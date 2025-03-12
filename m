From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.sentence-transformers: add optional-dependencies
Date: Wed, 12 Mar 2025 22:33:32 +0000
Message-ID: <371955.rc1992385640@nixpkgs.nixlore.dev>
In-Reply-To: <371955.rc1982900770@nixpkgs.nixlore.dev>
References: <371955@nixpkgs.nixlore.dev> <371955.rc1982900770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371955#discussion_r1992385640
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sentence-transformers/default.nix b/pkgs/development/python-modules/sentence-transformers/default.nix
> @@ -30,6 +31,8 @@ buildPythonPackage rec {
>    version = "3.4.1";
>    pyproject = true;
>  
> +  disabled = pythonOlder "3.9";

I usually omit those if the version in question is older than the one we currently support in nixpkgs.
So here, I would not add it.
