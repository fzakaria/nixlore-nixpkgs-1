From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mypy: 1.10.1 -> 1.11.2
Date: Tue, 10 Sep 2024 12:41:50 +0000
Message-ID: <336875.rc1751875920@nixpkgs.nixlore.dev>
In-Reply-To: <336875.patch.4fef1bd39a67@nixpkgs.nixlore.dev>
References: <336875@nixpkgs.nixlore.dev> <336875.patch.4fef1bd39a67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336875#discussion_r1751875920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
> @@ -131,6 +131,7 @@ buildPythonPackage rec {
>    meta = with lib; {
>      description = "Optional static typing for Python";
>      homepage = "https://www.mypy-lang.org";
> +    changelog = "https://mypy-lang.blogspot.com/2024/07/mypy-111-released.html";

This is not generally true. @dotlambda do you have a better one? otherwise I woudl drop this again 😅
