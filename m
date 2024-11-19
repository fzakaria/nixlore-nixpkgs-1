From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] windmill: use new cargo fetcher
Date: Tue, 19 Nov 2024 13:16:29 +0000
Message-ID: <357264.patch.787e57a54d3f@nixpkgs.nixlore.dev>
In-Reply-To: <357264@nixpkgs.nixlore.dev>
References: <357264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357264/commits/787e57a54d3fd4063e6b5b6b7fd8b5af349ff758
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windmill/Cargo.lock  | 11348 -------------------------
 pkgs/by-name/wi/windmill/package.nix |    12 +-
 2 files changed, 2 insertions(+), 11358 deletions(-)
 delete mode 100644 pkgs/by-name/wi/windmill/Cargo.lock

[nixlore: this patch is 277458 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/wi/windmill/Cargo.lock b/pkgs/by-name/wi/windmill/Cargo.lock
diff --git a/pkgs/by-name/wi/windmill/package.nix b/pkgs/by-name/wi/windmill/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/787e57a54d3fd4063e6b5b6b7fd8b5af349ff758.patch
