From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.inquirer: 3.2.5 -> 3.3.0
Date: Fri, 09 Aug 2024 13:39:25 +0000
Message-ID: <327632.rc1711484766@nixpkgs.nixlore.dev>
In-Reply-To: <327632.patch.5dc649b2e7d7@nixpkgs.nixlore.dev>
References: <327632@nixpkgs.nixlore.dev> <327632.patch.5dc649b2e7d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327632#discussion_r1711484766
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inquirer/default.nix b/pkgs/development/python-modules/inquirer/default.nix
> @@ -29,7 +29,7 @@ buildPythonPackage rec {
>      owner = "magmax";
>      repo = "python-inquirer";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-7No4Yw0zBGflvglx7G1/yjrsU/DkTrSz93DfIzokBYM=";
> +    hash = "sha256-M4EgQ/DX00CtAXRNvXoVKVWxj1jRpnNdG4qxOv20/MI=";
>    };
>  
>    nativeBuildInputs = [ poetry-core ];

```suggestion
  build-system = [ poetry-core ];
```
