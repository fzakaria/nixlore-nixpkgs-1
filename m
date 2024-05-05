From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdlib: 1.8.27 -> 1.8.28
Date: Sun, 05 May 2024 05:37:00 +0000
Message-ID: <306255.rc1590213425@nixpkgs.nixlore.dev>
In-Reply-To: <306255.patch.b8abbbf7b3d8@nixpkgs.nixlore.dev>
References: <306255@nixpkgs.nixlore.dev> <306255.patch.b8abbbf7b3d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306255#discussion_r1590213425
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tdlib/default.nix b/pkgs/development/libraries/tdlib/default.nix
> @@ -11,8 +11,8 @@ stdenv.mkDerivation {
>      # The tdlib authors do not set tags for minor versions, but

Let me know if I understood.

You basically keep track from `master` but do not use the `<version>-unstable-<date>` format because the upstream sets a version in CMakeLists?
