From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] age-plugin-tpm: 0.2.0 -> 0.3.0
Date: Tue, 18 Feb 2025 17:59:09 +0000
Message-ID: <382630.rc1960250311@nixpkgs.nixlore.dev>
In-Reply-To: <382630.rc1959048507@nixpkgs.nixlore.dev>
References: <382630@nixpkgs.nixlore.dev> <382630.rc1959048507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382630#discussion_r1960250311
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -112,6 +112,7 @@ in {
>    aesmd = runTestOn ["x86_64-linux"] ./aesmd.nix;
>    agate = runTest ./web-servers/agate.nix;
>    agda = handleTest ./agda.nix {};
> +  age-plugin-tpm-decrypt = handleTest ./age-plugin-tpm-decrypt.nix {};

Gotcha, curious, are there docs/PR on this change? I'm just curious to learn more.
