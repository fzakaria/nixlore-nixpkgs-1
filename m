From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] charmcraft: 3.4.3 -> 3.4.4
Date: Mon, 14 Apr 2025 15:05:57 +0000
Message-ID: <398565.rc2042350030@nixpkgs.nixlore.dev>
In-Reply-To: <398565.patch.f38b8836f614@nixpkgs.nixlore.dev>
References: <398565@nixpkgs.nixlore.dev> <398565.patch.f38b8836f614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398565#discussion_r2042350030
X-GitHub-Login: drupol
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

Usually a comment is added explaining why the test is disabled. To facilitate next reviews.
