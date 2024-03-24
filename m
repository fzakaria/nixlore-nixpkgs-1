From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jaraco-abode: 5.1.0 -> 5.1.1
Date: Sun, 24 Mar 2024 03:30:13 +0000
Message-ID: <298519.rc1536730027@nixpkgs.nixlore.dev>
In-Reply-To: <298519.patch.83c5b107971a@nixpkgs.nixlore.dev>
References: <298519@nixpkgs.nixlore.dev> <298519.patch.83c5b107971a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298519#discussion_r1536730027
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaraco-abode/default.nix b/pkgs/development/python-modules/jaraco-abode/default.nix
> @@ -24,7 +24,7 @@
>  
>  buildPythonPackage rec {
>    pname = "jaraco-abode";
> -  version = "5.1.0";
> +  version = "5.1.1";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
