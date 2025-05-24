From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.cynthion: 0.1.8 -> 0.2.0
Date: Sat, 24 May 2025 11:02:45 +0000
Message-ID: <409309.rc2105787069@nixpkgs.nixlore.dev>
In-Reply-To: <409309.patch.f40fdc43f53b@nixpkgs.nixlore.dev>
References: <409309@nixpkgs.nixlore.dev> <409309.patch.f40fdc43f53b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409309#discussion_r2105787069
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/luna-usb/default.nix b/pkgs/development/python-modules/luna-usb/default.nix
> @@ -21,15 +21,15 @@
>  }:
>  buildPythonPackage rec {
>    pname = "luna-usb";
> -  version = "0.1.3";
> +  version = "0.2.0";
>    pyproject = true;
> -  disabled = pythonOlder "3.8";
> +  disabled = pythonOlder "3.9";

```suggestion
```
same as https://github.com/NixOS/nixpkgs/pull/409309/files#r2105786998
