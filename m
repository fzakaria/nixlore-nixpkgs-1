From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] home-assistant: 2024.5.5 -> 2024.6.0
Date: Fri, 07 Jun 2024 01:17:58 +0000
Message-ID: <317573.rc1630494988@nixpkgs.nixlore.dev>
In-Reply-To: <317573.patch.5ebff117f5a7@nixpkgs.nixlore.dev>
References: <317573@nixpkgs.nixlore.dev> <317573.patch.5ebff117f5a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317573#discussion_r1630494988
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-matter-server/default.nix b/pkgs/development/python-modules/python-matter-server/default.nix
> @@ -56,7 +56,7 @@ in
>  
>  buildPythonPackage rec {
>    pname = "python-matter-server";
> -  version = "5.10.0";
> +  version = "6.1.0";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
