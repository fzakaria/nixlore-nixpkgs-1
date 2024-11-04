From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyfxa: fix build, add missing dependencies
Date: Mon, 04 Nov 2024 15:53:21 +0000
Message-ID: <353315.rc1827966563@nixpkgs.nixlore.dev>
In-Reply-To: <353315.patch.7d3e3f0d6161@nixpkgs.nixlore.dev>
References: <353315@nixpkgs.nixlore.dev> <353315.patch.7d3e3f0d6161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353315#discussion_r1827966563
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfxa/default.nix b/pkgs/development/python-modules/pyfxa/default.nix
> @@ -28,7 +30,10 @@ buildPythonPackage rec {
>      hash = "sha256-dTsWFWaqX6YypNJz9WSlcxJlYOstmTu2ZgOG3RPSViw=";
>    };
>  
> -  build-system = [ setuptools ];
> +  build-system = [
> +    setuptools

```suggestion
```
I don't see that at https://github.com/mozilla/PyFxA/blob/main/pyproject.toml
