From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.aiofiles: 23.2.1 -> 24.1.0
Date: Mon, 19 Aug 2024 09:21:11 +0000
Message-ID: <322279.rc1721474973@nixpkgs.nixlore.dev>
In-Reply-To: <322279.patch.d4e720fcd671@nixpkgs.nixlore.dev>
References: <322279@nixpkgs.nixlore.dev> <322279.patch.d4e720fcd671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322279#discussion_r1721474973
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiofiles/default.nix b/pkgs/development/python-modules/aiofiles/default.nix
> @@ -20,7 +20,7 @@ buildPythonPackage rec {
>      owner = "Tinche";
>      repo = pname;
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-EbRQD/AoTMWAlPOMWmD0UdFjRyjt5MUBkJtcydUCdHM=";
> +    hash = "sha256-uDKDMSNbMIlAaifpEBh1+q2bdZNUia8pPb30IOIgOAE=";
>    };
>  
>    nativeBuildInputs = [ hatchling ];

```suggestion
  build-system = [ hatchling ];
```
