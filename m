From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.toml-adapt: 0.3.3 -> 0.3.4
Date: Wed, 12 Feb 2025 19:11:39 +0000
Message-ID: <381366.rc1953257525@nixpkgs.nixlore.dev>
In-Reply-To: <381366.patch.4808c3c7b15c@nixpkgs.nixlore.dev>
References: <381366@nixpkgs.nixlore.dev> <381366.patch.4808c3c7b15c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381366#discussion_r1953257525
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/toml-adapt/default.nix b/pkgs/development/python-modules/toml-adapt/default.nix
> @@ -11,7 +11,7 @@
>  
>  buildPythonPackage rec {
>    pname = "toml-adapt";
> -  version = "0.3.3";
> +  version = "0.3.4";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.10";
```
