From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 21:09:08 +0000
Message-ID: <346043.rc1786847218@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786127628@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786127628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786847218
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/add-core-symbolication.nix b/pkgs/by-name/ap/apple-sdk/common/add-core-symbolication.nix
> @@ -0,0 +1,51 @@
> [...]
> +    version = "0-unstable-2018-06-17";
> +
> +    src = fetchFromGitHub {
> +      repo = "CoreSymbolication";
> +      owner = "matthewbauer";
> +      rev = "24c87c23664b3ee05dc7a5a87d647ae476a680e4";
> +      hash = "sha256-PzvLq94eNhP0+rLwGMKcMzxuD6MlrNI7iT/eV0obtSE=";
> +    };

As far as I know, it’s the most up-to-date fork of those headers. I could provide the definitions inline like I do for some of the other headers I reverse-engineered, but this work was already done.
