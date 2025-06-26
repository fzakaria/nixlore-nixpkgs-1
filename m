From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkg-config: Fix build with gcc-15
Date: Thu, 26 Jun 2025 03:32:45 +0000
Message-ID: <420107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420107
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add patch to compile with gcc-15 which made "bool" a keyword, not identifier.

The upstream is inactive for several years already, and their hosting platform requires [manual approval](https://gitlab.freedesktop.org/freedesktop/freedesktop/-/wikis/home#warning-restrictions-due-to-spam-warning) to be able to submit a PR, so patch is vendored, not submitted upstream.

## Things done

- Built on platform(s)
  - [x] x86_64-linux

I only built the source with this patch in nix-shell, actually re-building `pkg-config` from nixpkgs rebuilds whole world, hence this PR targets staging.

@RossComputerGuy You might be interested, I noticed your [issue on the upstream tracker](https://gitlab.freedesktop.org/pkg-config/pkg-config/-/issues/85)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/420107
base-commit: 4fe551db0e2f26ad27cfa7e277d40a3aa2d12378
