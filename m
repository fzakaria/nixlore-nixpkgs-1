From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.skrl: 1.4.2 -> 1.4.3
Date: Thu, 03 Apr 2025 20:30:11 +0000
Message-ID: <395738.rc2027698818@nixpkgs.nixlore.dev>
In-Reply-To: <395738.patch.4c4e9dee4540@nixpkgs.nixlore.dev>
References: <395738@nixpkgs.nixlore.dev> <395738.patch.4c4e9dee4540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395738#discussion_r2027698818
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skrl/default.nix b/pkgs/development/python-modules/skrl/default.nix
> @@ -16,15 +16,15 @@
>  
>  buildPythonPackage rec {
>    pname = "skrl";
> -  version = "1.4.2";
> +  version = "1.4.3";
>    pyproject = true;
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.8";
```
