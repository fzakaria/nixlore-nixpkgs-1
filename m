From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioimaplib: disable flaky test
Date: Fri, 16 May 2025 15:01:15 +0000
Message-ID: <405980.rc2093222925@nixpkgs.nixlore.dev>
In-Reply-To: <405980.rc2091889020@nixpkgs.nixlore.dev>
References: <405980@nixpkgs.nixlore.dev> <405980.rc2091889020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405980#discussion_r2093222925
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioimaplib/default.nix b/pkgs/development/python-modules/aioimaplib/default.nix
> @@ -17,10 +17,8 @@ buildPythonPackage rec {
>    version = "2.0.1";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.9";
> -
>    src = fetchFromGitHub {
> -    owner = "bamthomas";
> +    owner = "iroco-co";

I agree.
