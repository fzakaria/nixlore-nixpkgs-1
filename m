From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] splice.nix: remove toplevel {build,host,target}Platform in `__splicedPackages`
Date: Tue, 22 Oct 2024 17:16:31 +0000
Message-ID: <350299.rc1811108923@nixpkgs.nixlore.dev>
In-Reply-To: <350299.patch.95c1043ff553@nixpkgs.nixlore.dev>
References: <350299@nixpkgs.nixlore.dev> <350299.patch.95c1043ff553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350299#discussion_r1811108923
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -1,7 +1,6 @@
>  { stdenv, lib, fetchpatch
>  , recompressTarball
>  , buildPackages
> -, buildPlatform

was unused
