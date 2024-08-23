From: "Dovydas Kersys" <dovydas@kersys.lt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add dxwil
Date: Fri, 23 Aug 2024 22:14:54 +0000
Message-ID: <336881.patch.a20c12ad89b4@nixpkgs.nixlore.dev>
In-Reply-To: <336881@nixpkgs.nixlore.dev>
References: <336881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336881/commits/a20c12ad89b45e3585fcbfe1eed767cf252c0766
X-GitHub-Login: dxwil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          | 6 ++++++
 pkgs/data/icons/apple-cursor/default.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 349b6d2a9f3f..9ca35626562f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5630,6 +5630,12 @@
     githubId = 6689924;
     name = "David Terry";
   };
+  dxwil = {
+    email = "dovydas@kersys.lt";
+    github = "dxwil";
+    githubId = 90563298;
+    name = "Dovydas Kersys";
+  };
   dylan-gonzalez = {
     email = "dylcg10@gmail.com";
     github = "dylan-gonzalez";
diff --git a/pkgs/data/icons/apple-cursor/default.nix b/pkgs/data/icons/apple-cursor/default.nix
index b8bc15a2bf57..81643854fc42 100644
--- a/pkgs/data/icons/apple-cursor/default.nix
+++ b/pkgs/data/icons/apple-cursor/default.nix
@@ -31,6 +31,6 @@ in stdenv.mkDerivation rec {
     homepage = "https://github.com/ful1e5/apple_cursor";
     license = licenses.gpl3;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ colemickens ];
+    maintainers = with maintainers; [ colemickens dxwil ];
   };
 }
