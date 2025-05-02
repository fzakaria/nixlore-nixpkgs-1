From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ypy-websocket: disable failing test
Date: Fri, 02 May 2025 05:59:02 +0000
Message-ID: <403461.rc2071136078@nixpkgs.nixlore.dev>
In-Reply-To: <403461.patch.7d14fdcaf941@nixpkgs.nixlore.dev>
References: <403461@nixpkgs.nixlore.dev> <403461.patch.7d14fdcaf941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403461#discussion_r2071136078
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ypy-websocket/default.nix b/pkgs/development/python-modules/ypy-websocket/default.nix
> @@ -18,8 +18,6 @@ buildPythonPackage rec {
>    version = "0.12.4";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
as well as `build-system` and `dependecies` would be nice
