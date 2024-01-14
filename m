From: "aikooo7" <aikooo7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_solana-cli:_1.14.23_=E2=86=92_1.16.27?=
Date: Sun, 14 Jan 2024 20:42:10 +0000
Message-ID: <280788.rc1451799909@nixpkgs.nixlore.dev>
In-Reply-To: <280788.rc1451706786@nixpkgs.nixlore.dev>
References: <280788@nixpkgs.nixlore.dev> <280788.rc1451706786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280788#discussion_r1451799909
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/solana/default.nix b/pkgs/applications/blockchains/solana/default.nix
> @@ -59,6 +46,21 @@ rustPlatform.buildRustPackage rec {
>      inherit sha256;
>    };
>  
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;

> @arijoon the pattern you are mentioning is interesting for personal repos, but doesn't work for nixpkgs. it uses Import From Derivation which is disabled in nixpkgs. You can try it, but ofborg won't allow it.

I didn't know that, thanks for pointing out
