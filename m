From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] expidus.{calculator,file-manager}: pin to flutter v3.19
Date: Wed, 15 May 2024 01:53:57 +0000
Message-ID: <311815.patch.a22a985f13d5@nixpkgs.nixlore.dev>
In-Reply-To: <311815@nixpkgs.nixlore.dev>
References: <311815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311815/commits/a22a985f13d58b2bafb4964dd2bdf6376106a2d2
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/expidus/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/expidus/default.nix b/pkgs/desktops/expidus/default.nix
index 0ee812c03975..05cd356345e7 100644
--- a/pkgs/desktops/expidus/default.nix
+++ b/pkgs/desktops/expidus/default.nix
@@ -1,5 +1,10 @@
-{ callPackage }:
+{ callPackage, flutterPackages }:
 {
-  calculator = callPackage ./calculator {};
-  file-manager = callPackage ./file-manager {};
+  calculator = callPackage ./calculator {
+    flutter = flutterPackages.v3_19;
+  };
+
+  file-manager = callPackage ./file-manager {
+    flutter = flutterPackages.v3_19;
+  };
 }
