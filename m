From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seventeenlands: 0.1.42 -> 0.1.43
Date: Wed, 09 Apr 2025 06:08:15 +0000
Message-ID: <397292.patch.d6d4ac85c486@nixpkgs.nixlore.dev>
In-Reply-To: <397292@nixpkgs.nixlore.dev>
References: <397292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397292/commits/d6d4ac85c4866d7202930309f50e47c91bade865
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seventeenlands/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/seventeenlands/package.nix b/pkgs/by-name/se/seventeenlands/package.nix
index 821b23bf025c..ab5d25baf31a 100644
--- a/pkgs/by-name/se/seventeenlands/package.nix
+++ b/pkgs/by-name/se/seventeenlands/package.nix
@@ -5,11 +5,11 @@
 }:
 python3.pkgs.buildPythonApplication rec {
   pname = "seventeenlands";
-  version = "0.1.42";
+  version = "0.1.43";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-P/imV4vvyd6wgjqXzgfIAURFtFhLwX1eS8eiPl79oZk=";
+    hash = "sha256-oTF4dtMKhx2YR80goKTcyq2P0mxAKLE2Ze5HbMNvyGg=";
   };
 
   # No tests
