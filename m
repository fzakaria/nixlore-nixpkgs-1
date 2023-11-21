From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-your-shell: 1.3.0 -> 1.4.0
Date: Tue, 21 Nov 2023 21:41:33 +0000
Message-ID: <268831.rc1401238161@nixpkgs.nixlore.dev>
In-Reply-To: <268831.patch.d35ce9dd3bb4@nixpkgs.nixlore.dev>
References: <268831@nixpkgs.nixlore.dev> <268831.patch.d35ce9dd3bb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268831#discussion_r1401238161
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nix-your-shell/default.nix b/pkgs/shells/nix-your-shell/default.nix
> @@ -5,16 +5,16 @@
>  }:
>  rustPlatform.buildRustPackage rec {
>    pname = "nix-your-shell";
> -  version = "1.3.0";

Squash all commits.
