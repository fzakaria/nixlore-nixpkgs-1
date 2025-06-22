From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioftp: 0.25.1 -> 0.25.2
Date: Sun, 22 Jun 2025 17:57:04 +0000
Message-ID: <419002.rc2160418252@nixpkgs.nixlore.dev>
In-Reply-To: <419002.patch.3198b8235014@nixpkgs.nixlore.dev>
References: <419002@nixpkgs.nixlore.dev> <419002.patch.3198b8235014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419002#discussion_r2160418252
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioftp/default.nix b/pkgs/development/python-modules/aioftp/default.nix
> @@ -16,14 +16,14 @@
>  
>  buildPythonPackage rec {
>    pname = "aioftp";
> -  version = "0.25.1";
> +  version = "0.25.2";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.11";

```suggestion
  disabled = pythonOlder "3.9";
```
or remove
