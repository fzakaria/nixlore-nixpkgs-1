From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] age-plugin-tpm: 0.2.0 -> 0.3.0
Date: Tue, 18 Feb 2025 04:39:57 +0000
Message-ID: <382630.rc1959048507@nixpkgs.nixlore.dev>
In-Reply-To: <382630.patch.b9ae16305487@nixpkgs.nixlore.dev>
References: <382630@nixpkgs.nixlore.dev> <382630.patch.b9ae16305487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382630#discussion_r1959048507
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -112,6 +112,7 @@ in {
>    aesmd = runTestOn ["x86_64-linux"] ./aesmd.nix;
>    agate = runTest ./web-servers/agate.nix;
>    agda = handleTest ./agda.nix {};
> +  age-plugin-tpm-decrypt = handleTest ./age-plugin-tpm-decrypt.nix {};

Please use runTest instead of handleTest, the latter should really be deprecated by now.
