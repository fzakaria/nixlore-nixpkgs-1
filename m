From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odhcpd: 0-unstable-2026-11-30 -> 0-unstable-2026-12-06
Date: Sat, 12 Dec 2026 18:30:40 +0000
Message-ID: <601456.patch.0ce3b1ac0b02@nixpkgs.nixlore.dev>
In-Reply-To: <601456@nixpkgs.nixlore.dev>
References: <601456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601456/commits/0ce3b1ac0b022446c4d91cb8dc76f3de4d6ce4f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odhcpd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/od/odhcpd/package.nix b/pkgs/by-name/od/odhcpd/package.nix
index 427c44150401..de6fdff5a33e 100644
--- a/pkgs/by-name/od/odhcpd/package.nix
+++ b/pkgs/by-name/od/odhcpd/package.nix
@@ -16,14 +16,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "odhcpd";
-  version = "0-unstable-2026-11-30";
+  version = "0-unstable-2026-12-06";
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchgit {
     url = "https://git.openwrt.org/project/odhcpd.git";
-    rev = "d81c530cac648d4b35c6b63c902cc8f9f94cc90b";
-    hash = "sha256-JcKcnFGkTp7jDqafq6FBEpQqjyt+ZSsfJl6i9pFEgWY=";
+    rev = "2ff11d6b41d2bd53e6d5a2336694438e9b0e33a0";
+    hash = "sha256-gVc4J/ZGZYR8Qhf1HgKXB8Ji1m7Kp+/8iy7pP1lWHDg=";
   };
 
   nativeBuildInputs = [ cmake ];
