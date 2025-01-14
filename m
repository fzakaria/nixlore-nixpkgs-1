From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Tue, 14 Jan 2025 10:41:24 +0000
Message-ID: <373563.rc1914606956@nixpkgs.nixlore.dev>
In-Reply-To: <373563.patch.8b7dd9cdd94f@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.patch.8b7dd9cdd94f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1914606956
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ckzg/default.nix b/pkgs/development/python-modules/ckzg/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  '';
> +
> +  pythonImportsCheck = [ "ckzg" ];
> +
> +  meta = {
> +    changelog = "https://github.com/ethereum/c-kzg-4844/releases/tag/v${version}";
> +    description = "Minimal implementation of the Polynomial Commitments API for EIP-4844 and EIP-7594";
> +    homepage = "https://github.com/ethereum/c-kzg-4844";

```suggestion
    description = "Minimal implementation of the Polynomial Commitments API for EIP-4844 and EIP-7594";
    homepage = "https://github.com/ethereum/c-kzg-4844";
    changelog = "https://github.com/ethereum/c-kzg-4844/releases/tag/v${version}";
```
Not a blocker, but this order is more common AFAIK.
