From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] polkadot: use new cargo fetcher
Date: Mon, 18 Nov 2024 03:59:09 +0000
Message-ID: <356862.patch.f706221bcd6c@nixpkgs.nixlore.dev>
In-Reply-To: <356862@nixpkgs.nixlore.dev>
References: <356862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356862/commits/f706221bcd6c074391cf2632e57493c34edc3977
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/polkadot/Cargo.lock           | 24352 ----------------
 .../blockchains/polkadot/default.nix          |     8 +-
 2 files changed, 2 insertions(+), 24358 deletions(-)
 delete mode 100644 pkgs/applications/blockchains/polkadot/Cargo.lock

[nixlore: this patch is 540854 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/blockchains/polkadot/Cargo.lock b/pkgs/applications/blockchains/polkadot/Cargo.lock
diff --git a/pkgs/applications/blockchains/polkadot/default.nix b/pkgs/applications/blockchains/polkadot/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f706221bcd6c074391cf2632e57493c34edc3977.patch
