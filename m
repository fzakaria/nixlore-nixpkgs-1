From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.aiomisc: 17.5.2 -> 17.5.4
Date: Sun, 17 Mar 2024 20:06:59 +0000
Message-ID: <296726.rc1527605471@nixpkgs.nixlore.dev>
In-Reply-To: <296726.patch.c6f37df6466a@nixpkgs.nixlore.dev>
References: <296726@nixpkgs.nixlore.dev> <296726.patch.c6f37df6466a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296726#discussion_r1527605471
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiomisc/default.nix b/pkgs/development/python-modules/aiomisc/default.nix
> @@ -22,14 +22,14 @@
>  
>  buildPythonPackage rec {
>    pname = "aiomisc";
> -  version = "17.5.2";
> +  version = "17.5.4";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
