From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Rename android `sdkVer` and `ndkVer`
Date: Thu, 22 Aug 2024 16:55:21 +0000
Message-ID: <329964.rc1727499330@nixpkgs.nixlore.dev>
In-Reply-To: <329964.patch.35e5943d69e0@nixpkgs.nixlore.dev>
References: <329964@nixpkgs.nixlore.dev> <329964.patch.35e5943d69e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329964#discussion_r1727499330
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -60,6 +60,8 @@ rec {
>    armv7a-android-prebuilt = {
>      config = "armv7a-unknown-linux-androideabi";
>      rust.rustcTarget = "armv7-linux-androideabi";
> +    androidSdkVersion = "33";
> +    androidNdkVersion = "26";

Whoops put these in the wrong commit somehow.
