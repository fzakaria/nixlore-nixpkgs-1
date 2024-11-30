From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] treewide: use rustPlatform.bindgenHook
Date: Sat, 30 Nov 2024 13:49:13 +0000
Message-ID: <360427.rc1864259921@nixpkgs.nixlore.dev>
In-Reply-To: <360427.patch.23a60b0966dd@nixpkgs.nixlore.dev>
References: <360427@nixpkgs.nixlore.dev> <360427.patch.23a60b0966dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360427#discussion_r1864259921
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neothesia/package.nix b/pkgs/by-name/ne/neothesia/package.nix
> @@ -35,6 +35,7 @@ rustPlatform.buildRustPackage {
>      pkg-config
>      llvmPackages.clang

Also
