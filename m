From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_bettercap:_2.32.0_=E2=86=92_2.41.0?=
Date: Tue, 20 May 2025 21:36:30 +0000
Message-ID: <385937.rc2098915020@nixpkgs.nixlore.dev>
In-Reply-To: <385937.rc1976124704@nixpkgs.nixlore.dev>
References: <385937@nixpkgs.nixlore.dev> <385937.rc1976124704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385937#discussion_r2098915020
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bettercap/package.nix b/pkgs/by-name/be/bettercap/package.nix
> @@ -12,16 +12,16 @@
>  
>  buildGo122Module rec {

Tested that, it works with `buildGoModule`. 
Also, this commit will fix broken darwin's build (actually for now in `2.32.0`, unstable branch)
@lylythechosenone please, take your time to update this LoC. Thx in advance!
