From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages.ghostwriter: format with nixfmt-rfc-style
Date: Sun, 25 Aug 2024 03:17:33 +0000
Message-ID: <337156.patch.6c7caac32d87@nixpkgs.nixlore.dev>
In-Reply-To: <337156@nixpkgs.nixlore.dev>
References: <337156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337156/commits/6c7caac32d877a6a4e5ed22befce5699c4538d4d
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/ghostwriter/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/gear/ghostwriter/default.nix b/pkgs/kde/gear/ghostwriter/default.nix
index 1c63eb2a9f93..1bcb0e004050 100644
--- a/pkgs/kde/gear/ghostwriter/default.nix
+++ b/pkgs/kde/gear/ghostwriter/default.nix
@@ -16,8 +16,16 @@
 mkKdeDerivation {
   pname = "ghostwriter";
 
-  extraNativeBuildInputs = [pkg-config];
-  extraBuildInputs = [qtsvg qttools qtwebchannel qtwebengine qt5compat kdoctools hunspell];
+  extraNativeBuildInputs = [ pkg-config ];
+  extraBuildInputs = [
+    qtsvg
+    qttools
+    qtwebchannel
+    qtwebengine
+    qt5compat
+    kdoctools
+    hunspell
+  ];
 
   qtWrapperArgs = [
     "--prefix"
