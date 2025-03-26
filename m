From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] readest: 0.9.23 -> 0.9.28
Date: Wed, 26 Mar 2025 17:47:38 +0000
Message-ID: <392500.rc2014727746@nixpkgs.nixlore.dev>
In-Reply-To: <392500.patch.83f156b6e1f8@nixpkgs.nixlore.dev>
References: <392500@nixpkgs.nixlore.dev> <392500.patch.83f156b6e1f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392500#discussion_r2014727746
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -19,13 +19,13 @@
>  
>  rustPlatform.buildRustPackage rec {

Switching to finalAttrs would be nice but definitely not a blocker
