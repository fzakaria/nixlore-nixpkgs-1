From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.marshmallow-enum: remove
Date: Fri, 10 May 2024 12:01:06 +0000
Message-ID: <310496.rc1596667087@nixpkgs.nixlore.dev>
In-Reply-To: <310496.rc1596569817@nixpkgs.nixlore.dev>
References: <310496@nixpkgs.nixlore.dev> <310496.rc1596569817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310496#discussion_r1596667087
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marshmallow-dataclass/default.nix b/pkgs/development/python-modules/marshmallow-dataclass/default.nix
> @@ -15,7 +14,7 @@ buildPythonPackage rec {
>    version = "8.6.1";
>    format = "setuptools";
>  
> -  disabled = pythonOlder "3.6";
> +  disabled = pythonOlder "3.7";

sure
