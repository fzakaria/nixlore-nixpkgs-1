From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.flask-mailman: 0.3.0 -> 1.0.0
Date: Fri, 08 Dec 2023 17:11:13 +0000
Message-ID: <265776.rc1420798697@nixpkgs.nixlore.dev>
In-Reply-To: <265776.patch.8bb343163802@nixpkgs.nixlore.dev>
References: <265776@nixpkgs.nixlore.dev> <265776.patch.8bb343163802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265776#discussion_r1420798697
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-mailman/default.nix b/pkgs/development/python-modules/flask-mailman/default.nix
> @@ -10,16 +10,16 @@
>  
>  buildPythonPackage rec {
>    pname = "flask-mailman";
> -  version = "0.3.0";
> +  version = "1.0.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.7";
```
