From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyheos: update tag
Date: Thu, 13 Feb 2025 16:32:11 +0000
Message-ID: <381696.rc1954841880@nixpkgs.nixlore.dev>
In-Reply-To: <381696.patch.00c37e6f36e0@nixpkgs.nixlore.dev>
References: <381696@nixpkgs.nixlore.dev> <381696.patch.00c37e6f36e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381696#discussion_r1954841880
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyheos/default.nix b/pkgs/development/python-modules/pyheos/default.nix
> @@ -35,11 +35,11 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "pyheos" ];
>  
> -  meta = with lib; {
> -    changelog = "https://github.com/andrewsayre/pyheos/releases/tag/${src.tag}";
> +  meta = {
> +    changelog = "https://github.com/andrewsayre/pyheos/releases/tag/${version}";

Please keep
```suggestion
    changelog = "https://github.com/andrewsayre/pyheos/releases/tag/${src.tag}";
```
