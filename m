From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lixPackageSets.lix_2_92`: init
Date: Fri, 28 Mar 2025 21:10:14 +0000
Message-ID: <393444.rc2019386017@nixpkgs.nixlore.dev>
In-Reply-To: <393444.rc2019302332@nixpkgs.nixlore.dev>
References: <393444@nixpkgs.nixlore.dev> <393444.rc2019302332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393444#discussion_r2019386017
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
> @@ -91,23 +114,46 @@ stdenv.mkDerivation {
> [...]
>        pkg-config
>        flex
>        jq
>        meson
>        ninja
>        cmake
>        python3
> +      capnproto

Removed via the patch below.
