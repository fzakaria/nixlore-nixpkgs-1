From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hash-slinger: 3.3 -> 3.4
Date: Mon, 14 Apr 2025 19:50:04 +0000
Message-ID: <398656.patch.a2d247c95860@nixpkgs.nixlore.dev>
In-Reply-To: <398656@nixpkgs.nixlore.dev>
References: <398656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398656/commits/a2d247c95860e5dc8f8110bd46b54f3a89438322
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hash-slinger/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/hash-slinger/package.nix b/pkgs/by-name/ha/hash-slinger/package.nix
index c6a9ecd04be3..1bf69ea7ecac 100644
--- a/pkgs/by-name/ha/hash-slinger/package.nix
+++ b/pkgs/by-name/ha/hash-slinger/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "hash-slinger";
-  version = "3.3";
+  version = "3.4";
 
   src = fetchFromGitHub {
     owner = "letoams";
     repo = "hash-slinger";
     rev = version;
-    sha256 = "sha256-c6IZHUFuhcccUWZYSOUGFbKpTtwMclIvEvDX8gE5d8o=";
+    sha256 = "sha256-IN+jo2EuGx+3bnANKz+d/3opFBUCSmkBS/sCU3lT7Zs=";
   };
 
   pythonPath = with python3.pkgs; [
