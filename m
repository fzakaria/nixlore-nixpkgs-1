From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Mon, 05 Aug 2024 14:30:53 +0000
Message-ID: <286496.rc1704214141@nixpkgs.nixlore.dev>
In-Reply-To: <286496.patch.b9ae6e4e9e14@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev> <286496.patch.b9ae6e4e9e14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#discussion_r1704214141
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trogon/default.nix b/pkgs/development/python-modules/trogon/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Textualize";
> +    repo = "trogon";
> +    rev = "v${version}";
> +    hash = "sha256-5FMivnQ/+39MmYUmkAZwtH09FpTYDEDtsdmTrUCLHqY=";
> +  };
> +
> +  nativeBuildInputs = [ poetry-core ];

```suggestion
  build-system = [ poetry-core ];
```
