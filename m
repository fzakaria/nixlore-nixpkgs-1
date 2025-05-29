From: "Tobias M" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] hotspot: Add maintainer tmarkus
Date: Thu, 29 May 2025 16:41:06 +0000
Message-ID: <412125.patch.5125c5e5743a@nixpkgs.nixlore.dev>
In-Reply-To: <412125@nixpkgs.nixlore.dev>
References: <412125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412125/commits/5125c5e5743a80b12c09f63532663fb6ee121b47
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/hotspot/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/analysis/hotspot/default.nix b/pkgs/development/tools/analysis/hotspot/default.nix
index 357c593db83c..65c09e9cc453 100644
--- a/pkgs/development/tools/analysis/hotspot/default.nix
+++ b/pkgs/development/tools/analysis/hotspot/default.nix
@@ -102,6 +102,9 @@ stdenv.mkDerivation rec {
       gpl3Only
     ];
     platforms = platforms.linux;
-    maintainers = with maintainers; [ nh2 ];
+    maintainers = with maintainers; [
+      nh2
+      tmarkus
+    ];
   };
 }
