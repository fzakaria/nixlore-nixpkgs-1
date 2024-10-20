From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddnet: 18.4 -> 18.6
Date: Sun, 20 Oct 2024 09:46:39 +0000
Message-ID: <346915.rc1807747698@nixpkgs.nixlore.dev>
In-Reply-To: <346915.patch.93b0eb60e053@nixpkgs.nixlore.dev>
References: <346915@nixpkgs.nixlore.dev> <346915.patch.93b0eb60e053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346915#discussion_r1807747698
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ddnet/default.nix b/pkgs/games/ddnet/default.nix
> @@ -92,12 +92,12 @@ stdenv.mkDerivation rec {
> [...]
> -    })
> -  ];
> +#  patches = [
> +#    (fetchpatch {
> +#      url = "https://github.com/ddnet/ddnet/pull/8517/commits/c840bf45016a30e629f7684df5fab5d07b2c70d5.patch";
> +#      hash = "sha256-UG7pi0Xh/nAHFEF1RIyNZLewF+NFilTLARbV5oUlftc=";
> +#    })
> +#  ];

Could you remove these line completely?
```suggestion
```
