From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raffi: 0.4.0 -> 0.5.1
Date: Tue, 17 Sep 2024 19:09:02 +0000
Message-ID: <342392.rc1763760603@nixpkgs.nixlore.dev>
In-Reply-To: <342392.rc1763321712@nixpkgs.nixlore.dev>
References: <342392@nixpkgs.nixlore.dev> <342392.rc1763321712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342392#discussion_r1763760603
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raffi/package.nix b/pkgs/by-name/ra/raffi/package.nix
> @@ -8,16 +8,16 @@
>  
>  rustPlatform.buildRustPackage rec {

Don't use `assert`. `meta.broken` is okay.
But I don't see why it's needed if the fuzzel version in master is new enough.
