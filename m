From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] polkadot: use new cargo fetcher
Date: Tue, 19 Nov 2024 13:16:37 +0000
Message-ID: <357264.patch.5d51eda5e233@nixpkgs.nixlore.dev>
In-Reply-To: <357264@nixpkgs.nixlore.dev>
References: <357264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357264/commits/5d51eda5e2336f7bbb271c7ae203037e49b549d0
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

The whole patch: https://github.com/NixOS/nixpkgs/commit/5d51eda5e2336f7bbb271c7ae203037e49b549d0.patch
