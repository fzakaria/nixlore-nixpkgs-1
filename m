From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] charmcraft: 3.4.3 -> 3.4.4
Date: Mon, 14 Apr 2025 15:11:48 +0000
Message-ID: <398565.rc2042360277@nixpkgs.nixlore.dev>
In-Reply-To: <398565.rc2042350030@nixpkgs.nixlore.dev>
References: <398565@nixpkgs.nixlore.dev> <398565.rc2042350030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398565#discussion_r2042360277
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/craft-platforms/default.nix b/pkgs/development/python-modules/craft-platforms/default.nix
> @@ -47,6 +47,10 @@ buildPythonPackage rec {
>  
>    pytestFlagsArray = [ "tests/unit" ];
>  
> +  disabledTests = [
> +    "test_fuzz_get_platforms_build_plan_single_base"

Fixed :)
