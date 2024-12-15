From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.drawille: 0.1.0 -> 0.2.0
Date: Sun, 15 Dec 2024 10:18:37 +0000
Message-ID: <365331.patch.3394e1df73f4@nixpkgs.nixlore.dev>
In-Reply-To: <365331@nixpkgs.nixlore.dev>
References: <365331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365331/commits/3394e1df73f4df67aad0bb97a9c7300c5375fef4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/drawille/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/drawille/default.nix b/pkgs/development/python-modules/drawille/default.nix
index dbb88dc6fe37..648e9bf8e953 100644
--- a/pkgs/development/python-modules/drawille/default.nix
+++ b/pkgs/development/python-modules/drawille/default.nix
@@ -6,13 +6,13 @@
 
 buildPythonPackage rec {
   pname = "drawille";
-  version = "0.1.0";
+  version = "0.2.0";
 
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-t4nS8TWbEGKHibIbLfZZycPQxTiEzuJ7DYsa6Twi+8s=";
+    hash = "sha256-gVND4RYsWAUtTLZS75cPZ3Ht2QBC1UnsxuRTyXNqoa0=";
   };
 
   doCheck = false; # pypi package has no tests, git has no tags
