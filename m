From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.gfsubsets: 2024.2.5 -> 2024.5.9
Date: Tue, 14 May 2024 22:43:39 +0000
Message-ID: <311620.rc1600750456@nixpkgs.nixlore.dev>
In-Reply-To: <311620.patch.728467f6017e@nixpkgs.nixlore.dev>
References: <311620@nixpkgs.nixlore.dev> <311620.patch.728467f6017e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311620#discussion_r1600750456
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gfsubsets/default.nix b/pkgs/development/python-modules/gfsubsets/default.nix
> @@ -10,12 +10,12 @@
>  
>  buildPythonPackage rec {
>    pname = "gfsubsets";
> -  version = "2024.2.5";
> +  version = "2024.5.9";
>    gitTag = "v2024.02.05";

```suggestion
  gitTag = "v2024.05.09";
```
