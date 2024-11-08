From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytubefix: test failures
Date: Fri, 08 Nov 2024 10:35:54 +0000
Message-ID: <354126.rc1834116465@nixpkgs.nixlore.dev>
In-Reply-To: <354126.patch.b23f5362c52e@nixpkgs.nixlore.dev>
References: <354126@nixpkgs.nixlore.dev> <354126.patch.b23f5362c52e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354126#discussion_r1834116465
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytubefix/default.nix b/pkgs/development/python-modules/pytubefix/default.nix
> @@ -22,6 +23,13 @@ buildPythonPackage rec {
>  
>    nativeCheckInputs = [ pytestCheckHook ];
>  
> +  patches = [
> +    (fetchpatch {

```suggestion
    (fetchpatch { # https://github.com/JuanBindez/pytubefix/pull/316
```
