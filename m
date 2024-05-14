From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python package fixes
Date: Tue, 14 May 2024 13:25:15 +0000
Message-ID: <311156.rc1600040976@nixpkgs.nixlore.dev>
In-Reply-To: <311156.patch.2275343ee11f@nixpkgs.nixlore.dev>
References: <311156@nixpkgs.nixlore.dev> <311156.patch.2275343ee11f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311156#discussion_r1600040976
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blessings/default.nix b/pkgs/development/python-modules/blessings/default.nix
> @@ -12,14 +12,11 @@ buildPythonPackage rec {
> [...]
> -    sha256 = "98e5854d805f50a5b58ac2333411b0482516a8210f23f43308baeb58d77c157d";
> +    hash = "sha256-mOWFTYBfUKW1isIzNBGwSCUWqCEPI/QzCLrrWNd8FX0=";
>    };
>  
> -  # 4 failing tests, 2to3
> -  doCheck = false;
> -
>    propagatedBuildInputs = [ six ];

```suggestion
  dependencies = [ six ];
```
