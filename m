From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Thu, 16 Jan 2025 10:21:26 +0000
Message-ID: <373563.rc1918198136@nixpkgs.nixlore.dev>
In-Reply-To: <373563.patch.3224a886d71c@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.patch.3224a886d71c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1918198136
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-hash/default.nix b/pkgs/development/python-modules/eth-hash/default.nix
> @@ -1,52 +1,59 @@
> [...]
>      pysha3 = [ safe-pysha3 ];
>    };
>  
> -  meta = with lib; {
> +  meta = {
> +    changelog = "https://github.com/ethereum/eth-hash/blob/v${version}/docs/release_notes.rst";
>      description = "Ethereum hashing function keccak256";
>      homepage = "https://github.com/ethereum/eth-hash";

```suggestion
    description = "Ethereum hashing function keccak256";
    homepage = "https://github.com/ethereum/eth-hash";
    changelog = "https://github.com/ethereum/eth-hash/blob/v${version}/docs/release_notes.rst";
```
