From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.sentence-transformers: add optional-dependencies
Date: Thu, 06 Mar 2025 08:22:51 +0000
Message-ID: <371955.rc1982900770@nixpkgs.nixlore.dev>
In-Reply-To: <371955.patch.d66da6b65b98@nixpkgs.nixlore.dev>
References: <371955@nixpkgs.nixlore.dev> <371955.patch.d66da6b65b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371955#discussion_r1982900770
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sentence-transformers/default.nix b/pkgs/development/python-modules/sentence-transformers/default.nix
> @@ -30,6 +31,8 @@ buildPythonPackage rec {
>    version = "3.4.1";
>    pyproject = true;
>  
> +  disabled = pythonOlder "3.9";

Is this still required nowadays?
