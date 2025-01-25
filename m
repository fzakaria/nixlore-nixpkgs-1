From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] echidna 2.2.6 + fix hevm on ghc98
Date: Sat, 25 Jan 2025 11:33:18 +0000
Message-ID: <376526.rc1929527010@nixpkgs.nixlore.dev>
In-Reply-To: <376526.patch.38c5d6a1a752@nixpkgs.nixlore.dev>
References: <376526@nixpkgs.nixlore.dev> <376526.patch.38c5d6a1a752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376526#discussion_r1929527010
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/echidna/package.nix b/pkgs/by-name/ec/echidna/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +  description = "Ethereum smart contract fuzzer";
> +  license = lib.licenses.agpl3Plus;
> +  maintainers = with lib.maintainers; [
> +    arturcygan
> +    hellwolf
> +  ];
> +  platforms = lib.platforms.unix;
> +  mainProgram = "echidna-test";

This seems wrong.
