From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] windmill: use new cargo fetcher
Date: Mon, 18 Nov 2024 03:59:00 +0000
Message-ID: <356862.patch.2055c63afaf5@nixpkgs.nixlore.dev>
In-Reply-To: <356862@nixpkgs.nixlore.dev>
References: <356862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356862/commits/2055c63afaf5bcf904622fd77733c4f26f98ca52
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

The whole patch: https://github.com/NixOS/nixpkgs/commit/2055c63afaf5bcf904622fd77733c4f26f98ca52.patch
