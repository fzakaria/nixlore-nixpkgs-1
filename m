From: "lontivero" <lontivero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update WasabiWallet v2.0.8.1 -> v2.5.1
Date: Fri, 11 Apr 2025 18:23:17 +0000
Message-ID: <395909.rc2040087957@nixpkgs.nixlore.dev>
In-Reply-To: <395909.rc2039998035@nixpkgs.nixlore.dev>
References: <395909@nixpkgs.nixlore.dev> <395909.rc2039998035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395909#discussion_r2040087957
X-GitHub-Login: lontivero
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

I didn't changed the organization because of reviewer could result suspicious but yes, it is the correct thing to do.
