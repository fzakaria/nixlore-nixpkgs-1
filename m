From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.dash-bootstrap-components: 2.0.0 -> 2.0.2
Date: Fri, 18 Apr 2025 19:40:42 +0000
Message-ID: <399698.rc2051044774@nixpkgs.nixlore.dev>
In-Reply-To: <399698.patch.ded2d4120e40@nixpkgs.nixlore.dev>
References: <399698@nixpkgs.nixlore.dev> <399698.patch.ded2d4120e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399698#discussion_r2051044774
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash-bootstrap-components/default.nix b/pkgs/development/python-modules/dash-bootstrap-components/default.nix
> @@ -9,15 +9,15 @@
>  
>  buildPythonPackage rec {
>    pname = "dash-bootstrap-components";
> -  version = "2.0.0";
> +  version = "2.0.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
