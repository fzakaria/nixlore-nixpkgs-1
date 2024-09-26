From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.gfsubsets: 2024.5.9 -> 2024.9.25
Date: Thu, 26 Sep 2024 10:30:14 +0000
Message-ID: <344479.rc1776799496@nixpkgs.nixlore.dev>
In-Reply-To: <344479.patch.da3bbb93dc86@nixpkgs.nixlore.dev>
References: <344479@nixpkgs.nixlore.dev> <344479.patch.da3bbb93dc86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344479#discussion_r1776799496
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gfsubsets/default.nix b/pkgs/development/python-modules/gfsubsets/default.nix
> @@ -11,12 +11,12 @@
>  
>  buildPythonPackage rec {
>    pname = "gfsubsets";
> -  version = "2024.5.9";
> +  version = "2024.9.25";
>    gitTag = "v2024.02.05";

```suggestion
  gitTag = "v2024.09.25";
```
