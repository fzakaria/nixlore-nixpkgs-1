From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixForLinking: init
Date: Wed, 26 Feb 2025 22:20:15 +0000
Message-ID: <384099.rc1972502813@nixpkgs.nixlore.dev>
In-Reply-To: <384099.patch.f4d32e02000d@nixpkgs.nixlore.dev>
References: <384099@nixpkgs.nixlore.dev> <384099.patch.f4d32e02000d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384099#discussion_r1972502813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nurl/package.nix b/pkgs/by-name/nu/nurl/package.nix
> @@ -47,7 +47,7 @@ rustPlatform.buildRustPackage rec {
>          lib.makeBinPath [

IMO we should suffix here. The user might have a git version in PATH with more support for things and wonders why nurl fails, eg ssh clones?
