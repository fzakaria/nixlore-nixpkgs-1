From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retrospy: 6.8.3 -> 6.9
Date: Thu, 27 Mar 2025 16:00:07 +0000
Message-ID: <393763.patch.a44b26b487ac@nixpkgs.nixlore.dev>
In-Reply-To: <393763@nixpkgs.nixlore.dev>
References: <393763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393763/commits/a44b26b487ac565412e7633bc97adaf8efa9c614
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retrospy/deps.json   | 5 +++++
 pkgs/by-name/re/retrospy/package.nix | 4 ++--
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/retrospy/deps.json b/pkgs/by-name/re/retrospy/deps.json
index abcce66aff5c..14efee2207b5 100644
--- a/pkgs/by-name/re/retrospy/deps.json
+++ b/pkgs/by-name/re/retrospy/deps.json
@@ -209,6 +209,11 @@
     "version": "3.1.5",
     "hash": "sha256-3UehX9T+I81nfgv2dTHlpoPgYzXFk7kHr1mmlQOCBfw="
   },
+  {
+    "pname": "SixLabors.ImageSharp",
+    "version": "3.1.7",
+    "hash": "sha256-jMD/FiIwW1kNhTI6hKig8/QFOO3eTQX/C22cSAcKBH4="
+  },
   {
     "pname": "SkiaSharp",
     "version": "2.88.8",
diff --git a/pkgs/by-name/re/retrospy/package.nix b/pkgs/by-name/re/retrospy/package.nix
index 3f4e951ed29a..f0744008502c 100644
--- a/pkgs/by-name/re/retrospy/package.nix
+++ b/pkgs/by-name/re/retrospy/package.nix
@@ -8,13 +8,13 @@
   runCommandLocal,
 }:
 let
-  version = "6.8.3";
+  version = "6.9";
 
   src = fetchFromGitHub {
     owner = "retrospy";
     repo = "RetroSpy";
     rev = "v${version}";
-    hash = "sha256-NuLfFSRGOIB6h4b5XZ7Qs8y5L+fqozQfMr8q0xZAurQ=";
+    hash = "sha256-QoZcKFVjd0qYQ+Ds4Y/JKBPiL+z83wxm0ktuETX5ZPU=";
   };
 
   executables = [
