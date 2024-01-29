From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pkgs/stdenv/darwin:_move_bootstrap_files_defini?= =?utf-8?q?tions_to_bootstrap-fil=E2=80=A6?=
Date: Mon, 29 Jan 2024 09:13:03 +0000
Message-ID: <284628.r1848162864@nixpkgs.nixlore.dev>
In-Reply-To: <284628@nixpkgs.nixlore.dev>
References: <284628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284628#pullrequestreview-1848162864
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think `<nix/fetchurl.nix>` refers to [this fetchurl.nix](https://github.com/NixOS/nix/blob/44a0d044832050cc419d844e73b8e021b0643357/src/libexpr/fetchurl.nix#L4)? And that indicates the `system` argument as obsolete, so it's probably safe to drop.

LGTM

Reviewed-by: toonn <toonn@users.noreply.github.com>
