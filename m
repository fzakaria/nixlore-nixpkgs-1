From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: set sourceProvenance for bootstrap binary
Date: Tue, 26 Dec 2023 00:22:36 +0000
Message-ID: <275214.rc1436171343@nixpkgs.nixlore.dev>
In-Reply-To: <275214.patch.e25b2d4e377b@nixpkgs.nixlore.dev>
References: <275214@nixpkgs.nixlore.dev> <275214.patch.e25b2d4e377b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275214#discussion_r1436171343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
> @@ -26,7 +26,8 @@ rec {
>      inherit src;
>  
>      meta = with lib; {

Also why is meta not near the end of the mkDerivation function?
