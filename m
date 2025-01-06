From: "Guilherme Ananias" <iamguilhermeananias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] calibre: add missing fetchurl on linux derivation
Date: Mon, 06 Jan 2025 13:29:39 +0000
Message-ID: <371442.patch.298b9c4afdd1@nixpkgs.nixlore.dev>
In-Reply-To: <371442@nixpkgs.nixlore.dev>
References: <371442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371442/commits/298b9c4afdd119e33a01565cdaa458429abf25a6
X-GitHub-Login: noghartt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calibre/linux.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/calibre/linux.nix b/pkgs/by-name/ca/calibre/linux.nix
index f85ec35114b8..04c33e3c528c 100644
--- a/pkgs/by-name/ca/calibre/linux.nix
+++ b/pkgs/by-name/ca/calibre/linux.nix
@@ -28,6 +28,7 @@
   sqlite,
   xdg-utils,
   wrapGAppsHook3,
+  fetchurl,
   popplerSupport ? true,
   speechSupport ? true,
   unrarSupport ? false,
