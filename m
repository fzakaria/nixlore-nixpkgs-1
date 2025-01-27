From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Mon, 27 Jan 2025 18:00:55 +0000
Message-ID: <282798.rc1930974288@nixpkgs.nixlore.dev>
In-Reply-To: <282798.rc1930945920@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev> <282798.rc1930945920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#discussion_r1930974288
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-rev-with-hash/default.nix b/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-rev-with-hash/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, rustPlatform }:
> +let
> +  fs = lib.fileset;

Other import-cargo tests refer to the same URL.
They are almost the same tests, so this should have little impact. If there are any changes, I would like to make a separate PR.
