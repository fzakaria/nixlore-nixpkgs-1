From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tenacity: 9.1.2 -> 9.1.4
Date: Wed, 16 Jul 2025 15:59:03 +0000
Message-ID: <403127.rc2210845780@nixpkgs.nixlore.dev>
In-Reply-To: <403127.patch.3cdadc602513@nixpkgs.nixlore.dev>
References: <403127@nixpkgs.nixlore.dev> <403127.patch.3cdadc602513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403127#discussion_r2210845780
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tenacity/default.nix b/pkgs/development/python-modules/tenacity/default.nix
> @@ -33,11 +35,11 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "tenacity" ];
>  
> -  meta = with lib; {
> +  meta = {
>      homepage = "https://github.com/jd/tenacity";
>      changelog = "https://github.com/jd/tenacity/releases/tag/${version}";

```suggestion
    changelog = "https://github.com/jd/tenacity/releases/tag/${src.tag}";
```
