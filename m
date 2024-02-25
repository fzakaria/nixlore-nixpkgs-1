From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic-rs: add systemd files
Date: Sun, 25 Feb 2024 13:05:38 +0000
Message-ID: <291353.rc1501817614@nixpkgs.nixlore.dev>
In-Reply-To: <291353.patch.de75b3396a91@nixpkgs.nixlore.dev>
References: <291353@nixpkgs.nixlore.dev> <291353.patch.de75b3396a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291353#discussion_r1501817614
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/rustic-rs/default.nix b/pkgs/tools/backup/rustic-rs/default.nix
> @@ -38,6 +38,8 @@ rustPlatform.buildRustPackage rec {
>      done
>  
>      installShellCompletion rustic.{ba,fi,z}sh

Shells are lucky to end in sh!
