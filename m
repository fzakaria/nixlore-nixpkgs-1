From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansel: 0-unstable-2024-12-19 -> 0-unstable-2025-01-12
Date: Sun, 12 Jan 2025 18:53:02 +0000
Message-ID: <373262.patch.a910cab16130@nixpkgs.nixlore.dev>
In-Reply-To: <373262@nixpkgs.nixlore.dev>
References: <373262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373262/commits/a910cab161305c2e47b5c2a0d02c400063e10770
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index 8899d6efbbcc..fbc8c8046f6b 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -78,13 +78,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "ansel";
-  version = "0-unstable-2024-12-19";
+  version = "0-unstable-2025-01-12";
 
   src = fetchFromGitHub {
     owner = "aurelienpierreeng";
     repo = "ansel";
-    rev = "854924f0cefd485ede726eb060b765712c0d393c";
-    hash = "sha256-G8+A4c2d6OFfYo7T5sk8JsDw5RrNnH5Bmmo8YkCsbsA=";
+    rev = "c15d92ab7236e61454aaf8e8591777adfa3a73f7";
+    hash = "sha256-FVb4xoHIs+DJG6Lw6Qf755Tjt0Sg9i+Hp979/GgD3IQ=";
     fetchSubmodules = true;
   };
 
