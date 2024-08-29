From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjodycode: fix on darwin by adding fixDarwinDylibNames
Date: Thu, 29 Aug 2024 02:53:12 +0000
Message-ID: <336534.rc1735502042@nixpkgs.nixlore.dev>
In-Reply-To: <336534.patch.bf7d18570214@nixpkgs.nixlore.dev>
References: <336534@nixpkgs.nixlore.dev> <336534.patch.bf7d18570214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336534#discussion_r1735502042
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libjodycode/default.nix b/pkgs/development/libraries/libjodycode/default.nix
> @@ -32,8 +35,8 @@ stdenv.mkDerivation rec {
>    meta = with lib; {

If you're going to fixup `finalAttrs`, you should remove this `with lib;` while you're at it.
