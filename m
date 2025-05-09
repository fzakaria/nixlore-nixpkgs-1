From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlinhibit: 0.1.1 -> 0.1.2
Date: Fri, 09 May 2025 17:14:50 +0000
Message-ID: <405656.patch.a53774102779@nixpkgs.nixlore.dev>
In-Reply-To: <405656@nixpkgs.nixlore.dev>
References: <405656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405656/commits/a53774102779845d03616b6c65750fe04442a627
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wlinhibit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wl/wlinhibit/package.nix b/pkgs/by-name/wl/wlinhibit/package.nix
index 4117d51dde8f..1dbe6800a15d 100644
--- a/pkgs/by-name/wl/wlinhibit/package.nix
+++ b/pkgs/by-name/wl/wlinhibit/package.nix
@@ -11,13 +11,13 @@
 }:
 stdenv.mkDerivation {
   pname = "wlinhibit";
-  version = "0.1.1";
+  version = "0.1.2";
 
   src = fetchFromGitHub {
     owner = "0x5a4";
     repo = "wlinhibit";
-    rev = "v0.1.1";
-    hash = "sha256-YQHJ9sLHSV8GJP7IpRzmtDbeB86y/a48mLcYy4iDciw=";
+    rev = "v0.1.2";
+    hash = "sha256-mAEBnlIfW1R5+3CMH4ZumQ39Ss2K7PfW28I4/O9saWE=";
   };
 
   buildInputs = [
