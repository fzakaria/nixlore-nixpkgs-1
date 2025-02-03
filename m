From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_78: drop
Date: Mon, 03 Feb 2025 01:01:43 +0000
Message-ID: <378962.rc1938643798@nixpkgs.nixlore.dev>
In-Reply-To: <378962.patch.456cfd0fdb48@nixpkgs.nixlore.dev>
References: <378962@nixpkgs.nixlore.dev> <378962.patch.456cfd0fdb48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378962#discussion_r1938643798
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
> @@ -50,24 +50,7 @@ stdenv.mkDerivation (finalAttrs: rec {
> [...]
> -      # Remove this when updating to 79 - The patches are already applied upstream
> -      # https://bugzilla.mozilla.org/show_bug.cgi?id=1318905
> -
> -      # Combination of 3 changesets, modified to apply on 78:
> -      # - https://hg.mozilla.org/mozilla-central/rev/06d7e1b6b7e7
> -      # - https://hg.mozilla.org/mozilla-central/rev/ec48f15d085c
> -      # - https://hg.mozilla.org/mozilla-central/rev/6803dda74d33
> -      ./add-riscv64-support.patch

The patch file itself can also be removed.
