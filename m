From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pycfmodel: 0.21.2 -> 0.22.0, cfripper: 1.15.2 -> 1.15.3
Date: Fri, 09 Feb 2024 10:20:16 +0000
Message-ID: <287419.rc1484125752@nixpkgs.nixlore.dev>
In-Reply-To: <287419.patch.1c04fd269fb0@nixpkgs.nixlore.dev>
References: <287419@nixpkgs.nixlore.dev> <287419.patch.1c04fd269fb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287419#discussion_r1484125752
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycfmodel/default.nix b/pkgs/development/python-modules/pycfmodel/default.nix
> @@ -19,15 +19,15 @@ buildPythonPackage rec {
> [...]
>  
>    nativeBuildInputs = [
>      setuptools
>    ];
>  
>    propagatedBuildInputs = [
> -    pydantic
> +    pydantic_1

Only okay if native. Please override in cfripper instead.
