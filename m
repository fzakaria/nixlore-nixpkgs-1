From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] zed-editor: use new cargo fetcher
Date: Tue, 19 Nov 2024 14:48:27 +0000
Message-ID: <357294.patch.f768226ed161@nixpkgs.nixlore.dev>
In-Reply-To: <357294@nixpkgs.nixlore.dev>
References: <357294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357294/commits/f768226ed16156efafb7a4e34b3e7c6afef26d6a
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zed-editor/Cargo.lock  | 15536 -----------------------
 pkgs/by-name/ze/zed-editor/package.nix |    24 +-
 2 files changed, 2 insertions(+), 15558 deletions(-)
 delete mode 100644 pkgs/by-name/ze/zed-editor/Cargo.lock

[nixlore: this patch is 356487 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ze/zed-editor/Cargo.lock b/pkgs/by-name/ze/zed-editor/Cargo.lock
diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f768226ed16156efafb7a4e34b3e7c6afef26d6a.patch
