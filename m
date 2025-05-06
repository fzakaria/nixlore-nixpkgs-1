From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyberpunk-neon: 0-unstable-2025-04-17 -> 0-unstable-2025-05-05
Date: Tue, 06 May 2025 19:37:06 +0000
Message-ID: <404729.patch.9c147c1bfb0a@nixpkgs.nixlore.dev>
In-Reply-To: <404729@nixpkgs.nixlore.dev>
References: <404729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404729/commits/9c147c1bfb0a631b07fef6d94d17af8cc826ff39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyberpunk-neon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cy/cyberpunk-neon/package.nix b/pkgs/by-name/cy/cyberpunk-neon/package.nix
index 265f73e7c9bb..9c209040827b 100644
--- a/pkgs/by-name/cy/cyberpunk-neon/package.nix
+++ b/pkgs/by-name/cy/cyberpunk-neon/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "cyberpunk-neon";
-  version = "0-unstable-2025-04-17";
+  version = "0-unstable-2025-05-05";
 
   src = fetchFromGitHub {
     owner = "Roboron3042";
     repo = "Cyberpunk-Neon";
-    rev = "84f4817bf6e84fc24c3a93371f8de36613d76fa1";
-    hash = "sha256-aCQ0BfDrKUH+ati9oiLh4iGc0eoyt2d7Zyg5yXwZe30=";
+    rev = "e74c25c8507bbbb23d81d075402bd983a61ebe07";
+    hash = "sha256-LzoSC9O6173YcKvMWkSKkxsUVCZYMA844FnDfdr1gVc=";
   };
 
   outputs = [
