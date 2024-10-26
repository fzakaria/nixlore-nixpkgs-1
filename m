From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] djhtml: 3.0.6 -> 3.0.7
Date: Sat, 26 Oct 2024 13:49:16 +0000
Message-ID: <350641.rc1817855174@nixpkgs.nixlore.dev>
In-Reply-To: <350641.patch.f3305a504237@nixpkgs.nixlore.dev>
References: <350641@nixpkgs.nixlore.dev> <350641.patch.f3305a504237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350641#discussion_r1817855174
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/djhtml/default.nix b/pkgs/development/tools/djhtml/default.nix
> @@ -5,7 +5,7 @@
>  }:
>  buildPythonApplication rec {
>    pname = "djhtml";
> -  version = "3.0.6";
> +  version = "3.0.7";
>  
>    format = "setuptools";
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
