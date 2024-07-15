From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pastescript: remove nose dependency
Date: Mon, 15 Jul 2024 04:05:01 +0000
Message-ID: <327246.rc1677293549@nixpkgs.nixlore.dev>
In-Reply-To: <327246.patch.e426922e8162@nixpkgs.nixlore.dev>
References: <327246@nixpkgs.nixlore.dev> <327246.patch.e426922e8162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327246#discussion_r1677293549
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pastescript/default.nix b/pkgs/development/python-modules/pastescript/default.nix
> @@ -24,6 +22,8 @@ buildPythonPackage rec {
>      hash = "sha256-HCLSt81TUWRr7tKMb3DrSipLklZR2a/Ko1AdBsq7UXE=";
>    };
>  
> +  build-system = "setuptools";

```suggestion
  build-system = [ setuptools ];
```
