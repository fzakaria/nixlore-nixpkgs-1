From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.psd-tools: 1.10.7 -> 1.10.8
Date: Fri, 13 Jun 2025 21:43:24 +0000
Message-ID: <416227.rc2146145416@nixpkgs.nixlore.dev>
In-Reply-To: <416227.patch.e666c661ab41@nixpkgs.nixlore.dev>
References: <416227@nixpkgs.nixlore.dev> <416227.patch.e666c661ab41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416227#discussion_r2146145416
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psd-tools/default.nix b/pkgs/development/python-modules/psd-tools/default.nix
> @@ -19,7 +19,7 @@
>  
>  buildPythonPackage rec {
>    pname = "psd-tools";
> -  version = "1.10.7";
> +  version = "1.10.8";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
