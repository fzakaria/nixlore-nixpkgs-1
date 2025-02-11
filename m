From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.inequality: 1.1.0 -> 1.1.1
Date: Tue, 11 Feb 2025 05:28:08 +0000
Message-ID: <380833.rc1950251698@nixpkgs.nixlore.dev>
In-Reply-To: <380833.patch.5000025ece5c@nixpkgs.nixlore.dev>
References: <380833@nixpkgs.nixlore.dev> <380833.patch.5000025ece5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380833#discussion_r1950251698
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inequality/default.nix b/pkgs/development/python-modules/inequality/default.nix
> @@ -6,33 +6,41 @@
> [...]
>      tag = "v${version}";
> -    hash = "sha256-tKMpmsP19K4dyBCj84FBoGkEvrmQuSi77sY3uQYvz5s=";
> +    hash = "sha256-JVim2u+VF35dvD+y14WbA2+G4wktAGpin/GMe0uGhjc=";
>    };
>  
>    build-system = [ setuptools-scm ];
>  
>    propagatedBuildInputs = [

```suggestion
  dependencies = [
```
