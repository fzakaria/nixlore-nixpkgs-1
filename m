From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.11 -> 0.12
Date: Wed, 01 May 2024 21:15:49 +0000
Message-ID: <306077.rc1586838621@nixpkgs.nixlore.dev>
In-Reply-To: <306077.rc1586769292@nixpkgs.nixlore.dev>
References: <306077@nixpkgs.nixlore.dev> <306077.rc1586769292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306077#discussion_r1586838621
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-lambda/default.nix b/pkgs/development/tools/rust/cargo-lambda/default.nix
> @@ -9,7 +9,7 @@
>  , stdenv
>  , CoreServices
>  , Security
> -, zig

I believe some updates are in order.

1. In the documentation, use `zig` instead of `zig_VERSION`
2. In the examples you are touching (namely, those that work with zig 0.12), do like #307268
  - Optionally migrate them to by-name 
  - No worries about merge conflicts on my side, I can deal with them easily (it's just removing the offending commit)
