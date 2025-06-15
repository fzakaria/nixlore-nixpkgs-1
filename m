From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.requests: 2.32.3 -> 2.32.4
Date: Sun, 15 Jun 2025 11:50:48 +0000
Message-ID: <416500.rc2147680768@nixpkgs.nixlore.dev>
In-Reply-To: <416500.patch.627d42acfb6a@nixpkgs.nixlore.dev>
References: <416500@nixpkgs.nixlore.dev> <416500.patch.627d42acfb6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416500#discussion_r2147680768
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests/default.nix b/pkgs/development/python-modules/requests/default.nix
> @@ -17,25 +18,25 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-VTZUF3NOsYJVWQqf+euX6eHaho1MzWQCOZ6vaK8gp2A=";
> +  src = fetchFromGitHub {
> +    owner = "psf";
> +    repo = "requests";
> +    rev = "v2.32.4";

```suggestion
    tag = "v2.32.4";
```
