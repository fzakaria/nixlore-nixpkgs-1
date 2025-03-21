From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.azure-ai-vision-imageanalysis: fix meta attributes
Date: Fri, 21 Mar 2025 22:30:58 +0000
Message-ID: <391959.rc2008425409@nixpkgs.nixlore.dev>
In-Reply-To: <391959.patch.ff345e3e0583@nixpkgs.nixlore.dev>
References: <391959@nixpkgs.nixlore.dev> <391959.patch.ff345e3e0583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391959#discussion_r2008425409
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-ai-vision-imageanalysis/default.nix b/pkgs/development/python-modules/azure-ai-vision-imageanalysis/default.nix
> @@ -34,9 +34,9 @@ buildPythonPackage rec {
>    doCheck = false; # cannot import 'devtools_testutils'
>  
>    meta = {
> -    homepage = "https://github.com/Kalmat/PyMonCtl";
> +    description = "Provides AI algorithms for processing images";
> +    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/vision/azure-ai-vision-imageanalysis";
>      license = lib.licenses.bsd3;

```suggestion
    license = lib.licenses.mit;
```
