From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.total-connect-client: 2024.4 -> 2024.5
Date: Sat, 11 May 2024 14:25:56 +0000
Message-ID: <310750.rc1597456878@nixpkgs.nixlore.dev>
In-Reply-To: <310750.patch.44efd270d10c@nixpkgs.nixlore.dev>
References: <310750@nixpkgs.nixlore.dev> <310750.patch.44efd270d10c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310750#discussion_r1597456878
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/total-connect-client/default.nix b/pkgs/development/python-modules/total-connect-client/default.nix
> @@ -1,15 +1,16 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "total-connect-client";
> -  version = "2024.4";
> +  version = "2024.5";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.10";
```
