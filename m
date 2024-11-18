From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] vector: use new cargo fetcher
Date: Mon, 18 Nov 2024 03:59:37 +0000
Message-ID: <356862.patch.c318f67c3007@nixpkgs.nixlore.dev>
In-Reply-To: <356862@nixpkgs.nixlore.dev>
References: <356862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356862/commits/c318f67c300725e759219376db9931e542df73d2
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

The whole patch: https://github.com/NixOS/nixpkgs/commit/c318f67c300725e759219376db9931e542df73d2.patch
