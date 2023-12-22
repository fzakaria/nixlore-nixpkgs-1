From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.regenmaschine: 2023.11.0 -> 2023.12.0
Date: Fri, 22 Dec 2023 15:14:02 +0000
Message-ID: <276025.rc1435150069@nixpkgs.nixlore.dev>
In-Reply-To: <276025.patch.9f7ddbd2981c@nixpkgs.nixlore.dev>
References: <276025@nixpkgs.nixlore.dev> <276025.patch.9f7ddbd2981c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276025#discussion_r1435150069
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/regenmaschine/default.nix b/pkgs/development/python-modules/regenmaschine/default.nix
> @@ -14,7 +14,7 @@
>  
>  buildPythonPackage rec {
>    pname = "regenmaschine";
> -  version = "2023.11.0";
> +  version = "2023.12.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.10";
```
