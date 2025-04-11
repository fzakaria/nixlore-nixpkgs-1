From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update WasabiWallet v2.0.8.1 -> v2.5.1
Date: Fri, 11 Apr 2025 17:28:40 +0000
Message-ID: <395909.rc2039998035@nixpkgs.nixlore.dev>
In-Reply-To: <395909.patch.e1e6d98ddb6d@nixpkgs.nixlore.dev>
References: <395909@nixpkgs.nixlore.dev> <395909.patch.e1e6d98ddb6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395909#discussion_r2039998035
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wasabiwallet/package.nix b/pkgs/by-name/wa/wasabiwallet/package.nix
> @@ -27,18 +27,18 @@ let
> [...]
>    pname = "wasabiwallet";
> -  version = "2.0.8.1";
> +  version = "2.5.1";
>  
>    src = fetchurl {
> -    url = "https://github.com/zkSNACKs/WalletWasabi/releases/download/v${version}/Wasabi-${version}.tar.gz";
> -    sha256 = "sha256-9q93C8Q4MKrpvAs6cb4sgo3PDVhk9ZExeHIZ9Qm8P2w=";
> +    url = "https://github.com/zkSNACKs/WalletWasabi/releases/download/v${version}/Wasabi-${version}-linux-x64.tar.gz";

```suggestion
    url = "https://github.com/WalletWasabi/WalletWasabi/releases/download/v${version}/Wasabi-${version}-linux-x64.tar.gz";
```
