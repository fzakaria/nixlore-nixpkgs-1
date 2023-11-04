From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feat(solana): update to 1.17.3 for installation
Date: Sat, 04 Nov 2023 05:50:32 +0000
Message-ID: <263775.rc1382339469@nixpkgs.nixlore.dev>
In-Reply-To: <263775.patch.f4472eac04d4@nixpkgs.nixlore.dev>
References: <263775@nixpkgs.nixlore.dev> <263775.patch.f4472eac04d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263775#discussion_r1382339469
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/solana/default.nix b/pkgs/applications/blockchains/solana/default.nix
> @@ -12,36 +12,36 @@
> [...]
>      # See https://github.com/solana-labs/solana/issues/5826
>      "solana-genesis"
>    ]
>  }:
>  let
> -  version = "1.14.23";
> +  version = "1.17.3";
>    sha256 = "sha256-NUkkLzLNh8P7PFh/SVtd9JM18w3egDaaK80urGw1SSs=";

```suggestion
  hash = "";
```
