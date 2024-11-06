From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.playwrightcapture: 1.26.3 -> 1.27.0, python312Packages.lacuscore: 1.11.3 -> 1.12.0
Date: Wed, 06 Nov 2024 13:50:15 +0000
Message-ID: <353963.rc1831053603@nixpkgs.nixlore.dev>
In-Reply-To: <353963.patch.446aa3f0b262@nixpkgs.nixlore.dev>
References: <353963@nixpkgs.nixlore.dev> <353963.patch.446aa3f0b262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353963#discussion_r1831053603
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwrightcapture/default.nix b/pkgs/development/python-modules/playwrightcapture/default.nix
> @@ -22,7 +22,7 @@
>  
>  buildPythonPackage rec {
>    pname = "playwrightcapture";
> -  version = "1.26.3";
> +  version = "1.27.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
