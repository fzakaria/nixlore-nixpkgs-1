From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.aioazuredevops: fix pythonImportsCheck
Date: Sun, 21 Jul 2024 10:13:28 +0000
Message-ID: <326739.rc1685702646@nixpkgs.nixlore.dev>
In-Reply-To: <326739.patch.76446bce3d2c@nixpkgs.nixlore.dev>
References: <326739@nixpkgs.nixlore.dev> <326739.patch.76446bce3d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326739#discussion_r1685702646
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioazuredevops/default.nix b/pkgs/development/python-modules/aioazuredevops/default.nix
> @@ -54,16 +48,15 @@ buildPythonPackage rec {
> [...]
>    meta = with lib; {
>      changelog = "https://github.com/timmo001/aioazuredevops/releases/tag/${version}";
>      description = "Get data from the Azure DevOps API";
> -    mainProgram = "aioazuredevops";
>      homepage = "https://github.com/timmo001/aioazuredevops";
>      license = licenses.mit;
>      maintainers = with maintainers; [ dotlambda ];
> +    mainProgram = "aioazuredevops";

There is nothing in `$out/bin`.
