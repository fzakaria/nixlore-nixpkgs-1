From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.glean-parser: 10.0.3 -> 11.0.0
Date: Mon, 22 Jan 2024 23:21:50 +0000
Message-ID: <275435.rc1462542656@nixpkgs.nixlore.dev>
In-Reply-To: <275435.patch.7b1c0c3888de@nixpkgs.nixlore.dev>
References: <275435@nixpkgs.nixlore.dev> <275435.patch.7b1c0c3888de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275435#discussion_r1462542656
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glean-parser/default.nix b/pkgs/development/python-modules/glean-parser/default.nix
> @@ -15,15 +15,15 @@
>  
>  buildPythonPackage rec {
>    pname = "glean-parser";
> -  version = "10.0.3";
> +  version = "11.0.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.8";
```
