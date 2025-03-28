From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lixPackageSets.lix_2_92`: init
Date: Fri, 28 Mar 2025 20:46:40 +0000
Message-ID: <393444.rc2019346150@nixpkgs.nixlore.dev>
In-Reply-To: <393444.rc2019293353@nixpkgs.nixlore.dev>
References: <393444@nixpkgs.nixlore.dev> <393444.rc2019293353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393444#discussion_r2019346150
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
> @@ -299,4 +370,4 @@ stdenv.mkDerivation {
>      outputsToInstall = [ "out" ] ++ lib.optional enableDocumentation "man";
>      mainProgram = "nix";

OK, `clang-tools` is not spliced correctly in Lix's nix-eval-jobs packaging, it needs to do `buildPackages.clang-tools` instead and this will remove a bunch of unnecessary static builds.
