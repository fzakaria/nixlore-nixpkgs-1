From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.hmmlearn: 0.3.0 -> 0.3.2
Date: Wed, 06 Mar 2024 13:59:18 +0000
Message-ID: <293703.rc1514534174@nixpkgs.nixlore.dev>
In-Reply-To: <293703.patch.ba811185875b@nixpkgs.nixlore.dev>
References: <293703@nixpkgs.nixlore.dev> <293703.patch.ba811185875b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293703#discussion_r1514534174
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hmmlearn/default.nix b/pkgs/development/python-modules/hmmlearn/default.nix
> @@ -12,14 +12,14 @@
>  
>  buildPythonPackage rec {
>    pname = "hmmlearn";
> -  version = "0.3.0";
> +  version = "0.3.2";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.8";
```
