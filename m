From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.kiss-headers: fix format to pyproject
Date: Fri, 02 Feb 2024 00:17:20 +0000
Message-ID: <285534.rc1475358164@nixpkgs.nixlore.dev>
In-Reply-To: <285534.patch.d508f8120e1a@nixpkgs.nixlore.dev>
References: <285534@nixpkgs.nixlore.dev> <285534.patch.d508f8120e1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285534#discussion_r1475358164
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kiss-headers/default.nix b/pkgs/development/python-modules/kiss-headers/default.nix
> @@ -12,12 +12,13 @@ buildPythonPackage rec {
>      hash = "sha256-WeAzlC1yT+0nPSuB278z8T0XvPjbre051f/Rva5ujAk=";
>    };
>  
> +  nativeBuildInputs = [ hatchling ];

```suggestion
  nativeBuildInputs = [ hatchling ];

```
