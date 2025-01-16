From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Thu, 16 Jan 2025 07:21:18 +0000
Message-ID: <373563.rc1917864535@nixpkgs.nixlore.dev>
In-Reply-To: <373563.patch.757f4e6755ba@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.patch.757f4e6755ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1917864535
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-keys/default.nix b/pkgs/development/python-modules/eth-keys/default.nix
> @@ -48,29 +47,17 @@ buildPythonPackage rec {
> [...]
>      coincurve = [ coincurve ];
>    };
>  
> -  meta = with lib; {
> +  meta = {
> +    changelog = "https://github.com/ethereum/eth-keys/blob/v${version}/CHANGELOG.rst";
>      description = "Common API for Ethereum key operations";
>      homepage = "https://github.com/ethereum/eth-keys";

```suggestion
    description = "Common API for Ethereum key operations";
    homepage = "https://github.com/ethereum/eth-keys";
    changelog = "https://github.com/ethereum/eth-keys/blob/v${version}/CHANGELOG.rst";
```

Not sure if there is an official rule for this, but this order is more consensual I guess (feel free to ignore if it happens to be nit-picking).
