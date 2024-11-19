From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] vector: use new cargo fetcher
Date: Tue, 19 Nov 2024 13:20:09 +0000
Message-ID: <357266.patch.c379edd899c4@nixpkgs.nixlore.dev>
In-Reply-To: <357266@nixpkgs.nixlore.dev>
References: <357266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357266/commits/c379edd899c468521d3038270efecb04a04b9abf
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/vector/Cargo.lock  | 11863 ---------------------------
 pkgs/tools/misc/vector/default.nix |    14 +-
 2 files changed, 2 insertions(+), 11875 deletions(-)
 delete mode 100644 pkgs/tools/misc/vector/Cargo.lock

[nixlore: this patch is 292102 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/misc/vector/Cargo.lock b/pkgs/tools/misc/vector/Cargo.lock
diff --git a/pkgs/tools/misc/vector/default.nix b/pkgs/tools/misc/vector/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/c379edd899c468521d3038270efecb04a04b9abf.patch
