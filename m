From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calamares: 3.3.8, calamares-nixos-extensions: 0.3.18
Date: Thu, 01 Aug 2024 21:15:21 +0000
Message-ID: <331607.rc1700874949@nixpkgs.nixlore.dev>
In-Reply-To: <331607.rc1700860995@nixpkgs.nixlore.dev>
References: <331607@nixpkgs.nixlore.dev> <331607.rc1700860995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331607#discussion_r1700874949
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/calamares-nixos-extensions/default.nix b/pkgs/tools/misc/calamares-nixos-extensions/default.nix
> @@ -5,10 +5,10 @@ stdenv.mkDerivation rec {
>    version = "0.3.16";

(And it’s not entirely just a stylistic nitpick, because it makes it a lot easier to determine whether a package is the fixed version or not.)
