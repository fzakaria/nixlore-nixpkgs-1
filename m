From: =?utf-8?q?Nicolas_M=C3=A9meint?= <git@nicomem.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] authelia: 4.37.5 -> 4.38.9
Date: Tue, 26 Mar 2024 21:32:14 +0000
Message-ID: <299309.patch.1e89e858c7c3@nixpkgs.nixlore.dev>
In-Reply-To: <299309@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309/commits/1e89e858c7c3b3676a1bb60691d6a59c702d638d
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2411.section.md   |     3 +
 pkgs/servers/authelia/default.nix             |     4 +-
 pkgs/servers/authelia/package-lock.json       | 16137 ----------------
 pkgs/servers/authelia/sources.nix             |     8 +-
 pkgs/servers/authelia/update.sh               |    33 +-
 pkgs/servers/authelia/web.nix                 |    27 +-
 pkgs/top-level/all-packages.nix               |     2 +-
 7 files changed, 35 insertions(+), 16179 deletions(-)
 delete mode 100644 pkgs/servers/authelia/package-lock.json

[nixlore: this patch is 628629 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
diff --git a/pkgs/servers/authelia/default.nix b/pkgs/servers/authelia/default.nix
diff --git a/pkgs/servers/authelia/package-lock.json b/pkgs/servers/authelia/package-lock.json
diff --git a/pkgs/servers/authelia/sources.nix b/pkgs/servers/authelia/sources.nix
diff --git a/pkgs/servers/authelia/update.sh b/pkgs/servers/authelia/update.sh
diff --git a/pkgs/servers/authelia/web.nix b/pkgs/servers/authelia/web.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/1e89e858c7c3b3676a1bb60691d6a59c702d638d.patch
