From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Avoid Two Sets of systemd Binaries in System Closure
Date: Wed, 18 Oct 2023 17:59:11 +0000
Message-ID: <261798.rc1364308417@nixpkgs.nixlore.dev>
In-Reply-To: <261798.patch.79f60450063e@nixpkgs.nixlore.dev>
References: <261798@nixpkgs.nixlore.dev> <261798.patch.79f60450063e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261798#discussion_r1364308417
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -697,7 +699,13 @@ stdenv.mkDerivation (finalAttrs: {
>      export DESTDIR=/

Usually it should not be needed, but whatever.
