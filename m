From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.georss-generic-client: 0.7 -> 0.8
Date: Tue, 06 Feb 2024 05:31:38 +0000
Message-ID: <286366.rc1479240186@nixpkgs.nixlore.dev>
In-Reply-To: <286366.patch.80eca9cdca34@nixpkgs.nixlore.dev>
References: <286366@nixpkgs.nixlore.dev> <286366.patch.80eca9cdca34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286366#discussion_r1479240186
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/georss-generic-client/default.nix b/pkgs/development/python-modules/georss-generic-client/default.nix
> @@ -8,15 +8,15 @@
>  
>  buildPythonPackage rec {
>    pname = "georss-generic-client";
> -  version = "0.7";
> +  version = "0.8";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
