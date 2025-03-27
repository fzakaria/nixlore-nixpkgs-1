From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] taler-sync: 0.14.1 -> 0.14.2-unstable-2025-03-02
Date: Thu, 27 Mar 2025 10:59:29 +0000
Message-ID: <393685.patch.2e9eebe1e207@nixpkgs.nixlore.dev>
In-Reply-To: <393685@nixpkgs.nixlore.dev>
References: <393685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393685/commits/2e9eebe1e207aa9cfa298e0e714c2a6b44403caf
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taler-sync/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/taler-sync/package.nix b/pkgs/by-name/ta/taler-sync/package.nix
index 34f9021c759b..7eb982f9b120 100644
--- a/pkgs/by-name/ta/taler-sync/package.nix
+++ b/pkgs/by-name/ta/taler-sync/package.nix
@@ -19,12 +19,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "taler-sync";
-  version = "0.14.1";
+  version = "0.14.2-unstable-2025-03-02";
 
   src = fetchgit {
     url = "https://git.taler.net/sync.git";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-v+BBn9GZ+4Zc8iUebGmLtxAQN+7+cTdG8jNOpi+jN2c=";
+    rev = "10d0e97f191a8bd7de07049559a2eccb29a78507";
+    hash = "sha256-aihxgknPCE8tbRfncbMO/zHGg395LHVuXWyln2ryiCw=";
   };
 
   strictDeps = true;
