From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Thu, 16 Jan 2025 10:20:13 +0000
Message-ID: <373563.rc1918196352@nixpkgs.nixlore.dev>
In-Reply-To: <373563.patch.63b42ea0e745@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.patch.63b42ea0e745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1918196352
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-account/default.nix b/pkgs/development/python-modules/eth-account/default.nix
> @@ -39,15 +46,29 @@ buildPythonPackage rec {
> [...]
>  
>    pythonImportsCheck = [ "eth_account" ];
>  
> -  meta = with lib; {
> +  meta = {
> +    changelog = "https://github.com/ethereum/eth-account/blob/v${version}/docs/release_notes.rst";
>      description = "Account abstraction library for web3.py";
>      homepage = "https://github.com/ethereum/eth-account";

```suggestion
    description = "Account abstraction library for web3.py";
    homepage = "https://github.com/ethereum/eth-account";
    changelog = "https://github.com/ethereum/eth-account/blob/v${version}/docs/release_notes.rst";
```
