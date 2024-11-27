From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.yarl: 1.13.1 -> 1.18.0
Date: Wed, 27 Nov 2024 20:36:02 +0000
Message-ID: <359444.rc1861220418@nixpkgs.nixlore.dev>
In-Reply-To: <359444.patch.1de2916342a0@nixpkgs.nixlore.dev>
References: <359444@nixpkgs.nixlore.dev> <359444.patch.1de2916342a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359444#discussion_r1861220418
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yarl/default.nix b/pkgs/development/python-modules/yarl/default.nix
> @@ -45,6 +49,8 @@ buildPythonPackage rec {
>    '';
>  
>    nativeCheckInputs = [
> +    hypothesis
> +    pytest-codspeed

So this runs benchmarks? I'd rather not do that in Nixpkgs.
