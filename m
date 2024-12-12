From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.flask-limiter: 3.8.0 -> 3.9.2
Date: Thu, 12 Dec 2024 15:02:58 +0000
Message-ID: <364585.rc1882325687@nixpkgs.nixlore.dev>
In-Reply-To: <364585.patch.64459c885e9e@nixpkgs.nixlore.dev>
References: <364585@nixpkgs.nixlore.dev> <364585.patch.64459c885e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364585#discussion_r1882325687
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-limiter/default.nix b/pkgs/development/python-modules/flask-limiter/default.nix
> @@ -21,16 +21,16 @@
>  
>  buildPythonPackage rec {
>    pname = "flask-limiter";
> -  version = "3.8.0";
> +  version = "3.9.2";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
