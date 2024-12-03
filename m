From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.prettytable: 3.11.0 -> 3.12.0; python312Packages.jupysql: 0.10.13 -> 0.10.16
Date: Tue, 03 Dec 2024 10:19:09 +0000
Message-ID: <359274.rc1867440938@nixpkgs.nixlore.dev>
In-Reply-To: <359274.patch.f02e016caa44@nixpkgs.nixlore.dev>
References: <359274@nixpkgs.nixlore.dev> <359274.patch.f02e016caa44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359274#discussion_r1867440938
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prettytable/default.nix b/pkgs/development/python-modules/prettytable/default.nix
> @@ -32,17 +36,18 @@ buildPythonPackage rec {
>    dependencies = [ wcwidth ];
>  
>    nativeCheckInputs = [
> -    pytest-lazy-fixtures
>      pytestCheckHook
> +    pytest-cov

```suggestion
    pytest-cov-stub
```
