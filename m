From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Fri, 27 Sep 2024 05:49:09 +0000
Message-ID: <335751.c2378448545@nixpkgs.nixlore.dev>
In-Reply-To: <335751@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#issuecomment-2378448545
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The recent pushes should fix all build failures (aside from `insulator2`, but that's from the infamous `time` crate issue) and newly added packages have been updated to use the hooks as well. This should (hopefully) be ready for a final round of review

Result of `nixpkgs-review pr 335751` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- modrinth-app
- modrinth-app-unwrapped

  1 package blacklisted:

- nixos-install-tools

  1 package failed to build:

- insulator2

  8 packages built:

- cargo-tauri
- en-croissant
- gitbutler
- kiwitalk
- mouse-actions-gui
- nixpkgs-manual
- pot
- surrealist
