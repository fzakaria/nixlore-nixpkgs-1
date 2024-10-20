From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pydot: 2.0.0 -> 3.0.2
Date: Sun, 20 Oct 2024 08:20:37 +0000
Message-ID: <349805.rc1807726448@nixpkgs.nixlore.dev>
In-Reply-To: <349805.patch.e872feae7623@nixpkgs.nixlore.dev>
References: <349805@nixpkgs.nixlore.dev> <349805.patch.e872feae7623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349805#discussion_r1807726448
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydot/default.nix b/pkgs/development/python-modules/pydot/default.nix
> @@ -36,29 +43,14 @@ buildPythonPackage rec {
> [...]
> +  pytestFlagsArray = [ "test/test_pydot.py" ];
>  
>    pythonImportsCheck = [ "pydot" ];
>  
> -  meta = with lib; {
> +  meta = {
>      description = "Allows to create both directed and non directed graphs from Python";
>      homepage = "https://github.com/erocarrera/pydot";

```suggestion
    homepage = "https://github.com/erocarrera/pydot";
    changelog = "https://github.com/pydot/pydot/blob/v${version}/ChangeLog";
```
