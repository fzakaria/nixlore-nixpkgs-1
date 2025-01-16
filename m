From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Thu, 16 Jan 2025 10:21:42 +0000
Message-ID: <373563.rc1918198490@nixpkgs.nixlore.dev>
In-Reply-To: <373563.patch.5950ae0f2d7b@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.patch.5950ae0f2d7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1918198490
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-keyfile/default.nix b/pkgs/development/python-modules/eth-keyfile/default.nix
> @@ -36,10 +35,11 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "eth_keyfile" ];
>  
> -  meta = with lib; {
> +  meta = {
> +    changelog = "https://github.com/ethereum/eth-keyfile/blob/v${version}/CHANGELOG.rst";
>      description = "Tools for handling the encrypted keyfile format used to store private keys";
>      homepage = "https://github.com/ethereum/eth-keyfile";

```suggestion
    description = "Tools for handling the encrypted keyfile format used to store private keys";
    homepage = "https://github.com/ethereum/eth-keyfile";
    changelog = "https://github.com/ethereum/eth-keyfile/blob/v${version}/CHANGELOG.rst";
```
