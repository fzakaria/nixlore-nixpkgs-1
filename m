From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.glean-parser: 10.0.3 -> 11.0.1
Date: Mon, 22 Jan 2024 23:34:06 +0000
Message-ID: <263881.rc1462554953@nixpkgs.nixlore.dev>
In-Reply-To: <263881.patch.ff89453043d0@nixpkgs.nixlore.dev>
References: <263881@nixpkgs.nixlore.dev> <263881.patch.ff89453043d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263881#discussion_r1462554953
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glean-parser/default.nix b/pkgs/development/python-modules/glean-parser/default.nix
> @@ -15,15 +15,15 @@
>  
>  buildPythonPackage rec {
>    pname = "glean-parser";
> -  version = "10.0.3";
> +  version = "11.0.1";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.8";
```
