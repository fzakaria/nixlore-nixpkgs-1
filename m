From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eigenmath: 338-unstable-2025-04-03 -> 338-unstable-2025-04-18
Date: Fri, 18 Apr 2025 21:47:10 +0000
Message-ID: <399866.patch.9b0076fceaa8@nixpkgs.nixlore.dev>
In-Reply-To: <399866@nixpkgs.nixlore.dev>
References: <399866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399866/commits/9b0076fceaa83f9ab490ef01f069dac3ecb9efc5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eigenmath/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ei/eigenmath/package.nix b/pkgs/by-name/ei/eigenmath/package.nix
index ac943176d96a..02f72b00d352 100644
--- a/pkgs/by-name/ei/eigenmath/package.nix
+++ b/pkgs/by-name/ei/eigenmath/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "eigenmath";
-  version = "338-unstable-2025-04-03";
+  version = "338-unstable-2025-04-18";
 
   src = fetchFromGitHub {
     owner = "georgeweigt";
     repo = pname;
-    rev = "d12a72a9d6a01d0eaf84a8a9bfe255674b9ef1d3";
-    hash = "sha256-rmIxgLTXWN0lrtmdMp4morAjHbmhKiHv2WW6yGg8C7Q=";
+    rev = "2e11a03c19d9f8194a14b8578bcffc3d76d3b113";
+    hash = "sha256-Clsch47VfLqGi6RaQF8T+6cSRpsZjjJDMUYTK3tSidg=";
   };
 
   checkPhase =
