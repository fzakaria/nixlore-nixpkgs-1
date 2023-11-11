From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.canals: 0.8.1 -> 0.9.0
Date: Sat, 11 Nov 2023 09:27:41 +0000
Message-ID: <265342.rc1390186909@nixpkgs.nixlore.dev>
In-Reply-To: <265342.rc1382313806@nixpkgs.nixlore.dev>
References: <265342@nixpkgs.nixlore.dev> <265342.rc1382313806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265342#discussion_r1390186909
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/canals/default.nix b/pkgs/development/python-modules/canals/default.nix
> @@ -32,6 +33,7 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [
>      networkx
> +    typing-extensions
>    ];
>  
>    passthru.optional-dependencies = {

Opt. dependencies removed. Thanks.
