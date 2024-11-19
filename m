From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] golem: use new cargo fetcher
Date: Tue, 19 Nov 2024 13:21:27 +0000
Message-ID: <357268.patch.15923d84819f@nixpkgs.nixlore.dev>
In-Reply-To: <357268@nixpkgs.nixlore.dev>
References: <357268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357268/commits/15923d84819f60bde5e8763f196ced6bfa7593cc
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/golem/Cargo.lock  | 11480 ----------------------------
 pkgs/by-name/go/golem/package.nix |     8 +-
 2 files changed, 2 insertions(+), 11486 deletions(-)
 delete mode 100644 pkgs/by-name/go/golem/Cargo.lock

[nixlore: this patch is 281035 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/go/golem/Cargo.lock b/pkgs/by-name/go/golem/Cargo.lock
diff --git a/pkgs/by-name/go/golem/package.nix b/pkgs/by-name/go/golem/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/15923d84819f60bde5e8763f196ced6bfa7593cc.patch
