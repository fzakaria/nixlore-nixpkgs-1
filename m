From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.loguru: speed-up tests phase
Date: Thu, 13 Jun 2024 00:58:15 +0000
Message-ID: <317334.rc1637325807@nixpkgs.nixlore.dev>
In-Reply-To: <317334.patch.bbcc7c9454ae@nixpkgs.nixlore.dev>
References: <317334@nixpkgs.nixlore.dev> <317334.patch.bbcc7c9454ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317334#discussion_r1637325807
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/loguru/default.nix b/pkgs/development/python-modules/loguru/default.nix
> @@ -25,6 +26,7 @@ buildPythonPackage rec {
>  
>    nativeCheckInputs = [
>      pytestCheckHook
> +    pytest-xdist

```suggestion
    pytest-xdist # massive speedup, not tested by upstream
```
