From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.weasyprint: 60.2 -> 61.1
Date: Thu, 07 Mar 2024 16:40:50 +0000
Message-ID: <288318.rc1516491947@nixpkgs.nixlore.dev>
In-Reply-To: <288318.patch.0c3df80be75b@nixpkgs.nixlore.dev>
References: <288318@nixpkgs.nixlore.dev> <288318.patch.0c3df80be75b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288318#discussion_r1516491947
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
> @@ -24,15 +24,15 @@
>  
>  buildPythonPackage rec {
>    pname = "weasyprint";
> -  version = "60.2";
> +  version = "61.1";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
