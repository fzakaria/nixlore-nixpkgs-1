From: "Unidealistic Raccoon" <me@ursuslotor.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komikku: 1.29.0 -> 1.31.0
Date: Thu, 07 Dec 2023 20:25:11 +0000
Message-ID: <272756.patch.2cb470d63fa7@nixpkgs.nixlore.dev>
In-Reply-To: <272756@nixpkgs.nixlore.dev>
References: <272756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272756/commits/2cb470d63fa713cb4f52d6f28725f46cbc54cd2d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/valos/Komikku/-/compare/v1.29.0...v1.31.0

Changelog: https://gitlab.com/valos/Komikku/-/releases/v1.31.0
---
 pkgs/applications/graphics/komikku/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/komikku/default.nix b/pkgs/applications/graphics/komikku/default.nix
index fc2437c1c4c5..42cb2a90a930 100644
--- a/pkgs/applications/graphics/komikku/default.nix
+++ b/pkgs/applications/graphics/komikku/default.nix
@@ -19,7 +19,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "komikku";
-  version = "1.29.0";
+  version = "1.31.0";
 
   format = "other";
 
@@ -27,7 +27,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "valos";
     repo = "Komikku";
     rev = "v${version}";
-    hash = "sha256-efKYmsDbdDxgOHkv05zwlq88NzW7pYOQOYcJqPeKXkY=";
+    hash = "sha256-7u7F2Z1fYr3S1Sx9FAVmimQbT0o6tb96jXG0o9+4/rc=";
   };
 
   nativeBuildInputs = [
