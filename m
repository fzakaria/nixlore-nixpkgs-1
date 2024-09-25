From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yutto: 2.0.0-beta.40 -> 2.0.0-beta.43
Date: Wed, 25 Sep 2024 11:50:35 +0000
Message-ID: <341333.rc1775082756@nixpkgs.nixlore.dev>
In-Reply-To: <341333.patch.58a08b59ae07@nixpkgs.nixlore.dev>
References: <341333@nixpkgs.nixlore.dev> <341333.patch.58a08b59ae07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341333#discussion_r1775082756
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/biliass/default.nix b/pkgs/development/python-modules/biliass/default.nix
> @@ -3,28 +3,30 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "biliass";
> -  version = "1.3.11";
> +  version = "1.3.13";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

```suggestion
```
I recommend you to drop this as it is not that useful and requires to be kept up to date.
