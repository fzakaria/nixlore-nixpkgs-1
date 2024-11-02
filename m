From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.whispers: 2.3.0 -> 2.4.0
Date: Sat, 02 Nov 2024 19:26:00 +0000
Message-ID: <353077.rc1826711015@nixpkgs.nixlore.dev>
In-Reply-To: <353077.patch.f5478d459063@nixpkgs.nixlore.dev>
References: <353077@nixpkgs.nixlore.dev> <353077.patch.f5478d459063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353077#discussion_r1826711015
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/whispers/default.nix b/pkgs/development/python-modules/whispers/default.nix
> @@ -60,6 +75,13 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "whispers" ];
>  
> +  disabledTests = [
> +    # AssertionErrors
> +    "test_pairs"
> +    "test_run"
> +    "test_ast_dump"

Note to self: track down what's going on with these tests and fix them.
