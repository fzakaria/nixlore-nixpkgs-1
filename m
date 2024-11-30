From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] treewide: use rustPlatform.bindgenHook
Date: Sat, 30 Nov 2024 13:48:59 +0000
Message-ID: <360427.rc1864259877@nixpkgs.nixlore.dev>
In-Reply-To: <360427.patch.3c352ba05186@nixpkgs.nixlore.dev>
References: <360427@nixpkgs.nixlore.dev> <360427.patch.3c352ba05186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360427#discussion_r1864259877
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/scx/scx_rustscheds.nix b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
> @@ -25,6 +25,7 @@ rustPlatform.buildRustPackage {
>    nativeBuildInputs = [
>      pkg-config
>      llvmPackages.clang

Is this still needed?
