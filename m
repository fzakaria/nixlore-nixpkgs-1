From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.babeltrace: init at 1.5.11
Date: Sun, 16 Jun 2024 04:46:47 +0000
Message-ID: <310617.rc1641609284@nixpkgs.nixlore.dev>
In-Reply-To: <310617.patch.0d7dc9e3fecf@nixpkgs.nixlore.dev>
References: <310617@nixpkgs.nixlore.dev> <310617.patch.0d7dc9e3fecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310617#discussion_r1641609284
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/babeltrace/default.nix b/pkgs/development/tools/misc/babeltrace/default.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation rec {

After the 1.5.8 -> 1.5.11 commit, or even before it, it'd be nice to format with `nixfmt` the expression, and also switch to `finalAttrs:` pattern.
