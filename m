From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] echidna 2.2.6 + fix hevm on ghc98
Date: Sat, 25 Jan 2025 12:30:10 +0000
Message-ID: <376526.rc1929534757@nixpkgs.nixlore.dev>
In-Reply-To: <376526.rc1929527010@nixpkgs.nixlore.dev>
References: <376526@nixpkgs.nixlore.dev> <376526.rc1929527010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376526#discussion_r1929534757
X-GitHub-Login: hellwolf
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

fixed.
