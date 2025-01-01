From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pyperf: 2.7.0 -> 2.8.1
Date: Wed, 01 Jan 2025 02:57:55 +0000
Message-ID: <362364.rc1900312212@nixpkgs.nixlore.dev>
In-Reply-To: <362364.patch.4d5a570267de@nixpkgs.nixlore.dev>
References: <362364@nixpkgs.nixlore.dev> <362364.patch.4d5a570267de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362364#discussion_r1900312212
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyperf/default.nix b/pkgs/development/python-modules/pyperf/default.nix
> @@ -10,14 +10,14 @@
>  
>  buildPythonPackage rec {
>    pname = "pyperf";
> -  version = "2.7.0";
> +  version = "2.8.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
