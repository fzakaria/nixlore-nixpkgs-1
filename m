From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedimint: 0.5.1 -> 0.7.1
Date: Mon, 05 May 2025 23:05:51 +0000
Message-ID: <397967.rc2074350970@nixpkgs.nixlore.dev>
In-Reply-To: <397967.patch.c0f52c28cd35@nixpkgs.nixlore.dev>
References: <397967@nixpkgs.nixlore.dev> <397967.patch.c0f52c28cd35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397967#discussion_r2074350970
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fedimint/package.nix b/pkgs/by-name/fe/fedimint/package.nix
> @@ -45,7 +45,7 @@ rustPlatform.buildRustPackage rec {
>      mkdir -p $fedimint/bin $fedimintCli/bin $gateway/bin $gatewayCli/bin $devimint/bin
>  
>      # delete fuzzing targets and other binaries no one cares about
> -    binsToKeep=(fedimint-cli fedimint-dbtool recoverytool fedimintd gatewayd gateway-cli gateway-cln-extension devimint)

This binary does not exist anymore.
