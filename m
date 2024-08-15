From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python312Packages.aiohomekit: 3.2.1 -> 3.2.2
Date: Thu, 15 Aug 2024 12:56:35 +0000
Message-ID: <333291.rc1718366710@nixpkgs.nixlore.dev>
In-Reply-To: <333291@nixpkgs.nixlore.dev>
References: <333291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333291#discussion_r1718366710
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohomekit/default.nix b/pkgs/development/python-modules/aiohomekit/default.nix
> @@ -30,7 +30,7 @@ buildPythonPackage rec {
>      owner = "Jc2k";
>      repo = "aiohomekit";
>      rev = "refs/tags/${version}";
> -    hash = "sha256-bv+xt6rp3cs8FhAw8b8Que5ABeD5+7z+LOb5C1PbzXI=";
> +    hash = "sha256-SeK0CZesGatPQdwjr4u28m+ZIojlM02GCftX/q8Dg4g=";
>    };
>  
>    nativeBuildInputs = [ poetry-core ];

```suggestion
  build-system = [ poetry-core ];
```
