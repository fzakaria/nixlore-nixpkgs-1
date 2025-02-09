From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aria2p: Change python3Packages.appdirs to python3Packages.platformdirs in dependencies
Date: Sun, 09 Feb 2025 22:53:44 +0000
Message-ID: <380746.rc1948259875@nixpkgs.nixlore.dev>
In-Reply-To: <380746.patch.9208cef238e9@nixpkgs.nixlore.dev>
References: <380746@nixpkgs.nixlore.dev> <380746.patch.9208cef238e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380746#discussion_r1948259875
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aria2p/default.nix b/pkgs/development/python-modules/aria2p/default.nix
> @@ -37,8 +37,8 @@ buildPythonPackage rec {
>    nativeBuildInputs = [ pdm-backend ];
>  
>    propagatedBuildInputs = [

```suggestion
  dependencies = [
```
