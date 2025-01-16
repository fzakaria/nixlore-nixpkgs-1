From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Thu, 16 Jan 2025 10:19:46 +0000
Message-ID: <373563.rc1918195771@nixpkgs.nixlore.dev>
In-Reply-To: <373563.patch.fd02b0a15363@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.patch.fd02b0a15363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1918195771
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-abi/default.nix b/pkgs/development/python-modules/eth-abi/default.nix
> @@ -8,56 +8,48 @@
> [...]
> 
>    pythonImportsCheck = [ "eth_abi" ];
> 
> -  meta = with lib; {
> +  meta = {
> +    changelog = "https://github.com/ethereum/eth-abi/blob/v${version}/docs/release_notes.rst";
>      description = "Ethereum ABI utilities";
>      homepage = "https://github.com/ethereum/eth-abi";

```suggestion
    description = "Ethereum ABI utilities";
    homepage = "https://github.com/ethereum/eth-abi";
    changelog = "https://github.com/ethereum/eth-abi/blob/v${version}/docs/release_notes.rst";
```
(if you don't mind)
