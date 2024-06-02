From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdlib: 1.8.27 -> 1.8.28
Date: Sun, 02 Jun 2024 21:38:48 +0000
Message-ID: <306255.rc1623656809@nixpkgs.nixlore.dev>
In-Reply-To: <306255.rc1590213425@nixpkgs.nixlore.dev>
References: <306255@nixpkgs.nixlore.dev> <306255.rc1590213425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306255#discussion_r1623656809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tdlib/default.nix b/pkgs/development/libraries/tdlib/default.nix
> @@ -11,8 +11,8 @@ stdenv.mkDerivation {
>      # The tdlib authors do not set tags for minor versions, but

You basically need to find the commit with the version bump and that is the version.
