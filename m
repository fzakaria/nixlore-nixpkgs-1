From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kafka-delta-ingest: unstable-2021-12-08 -> 0-unstable-2024-11-05
Date: Tue, 05 Nov 2024 22:51:52 +0000
Message-ID: <353805.rc1830117338@nixpkgs.nixlore.dev>
In-Reply-To: <353805.patch.7fe7727384b2@nixpkgs.nixlore.dev>
References: <353805@nixpkgs.nixlore.dev> <353805.patch.7fe7727384b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353805#discussion_r1830117338
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kafka-delta-ingest/default.nix b/pkgs/development/tools/kafka-delta-ingest/default.nix
> @@ -33,11 +40,12 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoLock = {
>      lockFile = ./Cargo.lock;
> -    outputHashes = {
> -      "deltalake-0.4.1" = "sha256-0v3n+qMbBhw53qPuZdhGSO+aqc6j8T577fnyEIQmPDU=";
> -    };

Since no git crates are left you should switch to `fetchCargoTarball`.
