From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.aeidon: modernize
Date: Thu, 29 Aug 2024 16:43:48 +0000
Message-ID: <338224.rc1736688325@nixpkgs.nixlore.dev>
In-Reply-To: <338224.patch.025f1566cd45@nixpkgs.nixlore.dev>
References: <338224@nixpkgs.nixlore.dev> <338224.patch.025f1566cd45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338224#discussion_r1736688325
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aeidon/default.nix b/pkgs/development/python-modules/aeidon/default.nix
> @@ -52,9 +42,10 @@ buildPythonPackage rec {
>    pythonImportsCheck = [ "aeidon" ];
>  
>    meta = with lib; {
> +    changelog = "https://github.com/otsaloma/gaupol/releases/tag/${version}";
>      description = "Reading, writing and manipulationg text-based subtitle files";
>      homepage = "https://github.com/otsaloma/gaupol";
> -    license = licenses.gpl3Only;
> +    license = licenses.gpl3Plus;

@erictapen Even the license was wrong. Please check all the others.
