From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] zchaff: update homepage
Date: Sat, 04 Jan 2025 18:27:11 +0000
Message-ID: <370930.patch.101687aeef42@nixpkgs.nixlore.dev>
In-Reply-To: <370930@nixpkgs.nixlore.dev>
References: <370930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370930/commits/101687aeef4285f7f283a7556bf1d33fced50433
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zc/zchaff/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zc/zchaff/package.nix b/pkgs/by-name/zc/zchaff/package.nix
index 4e486c5a9512..c0ffc52641da 100644
--- a/pkgs/by-name/zc/zchaff/package.nix
+++ b/pkgs/by-name/zc/zchaff/package.nix
@@ -26,7 +26,7 @@ clangStdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    homepage = "https://www.princeton.edu/~chaff/zchaf";
+    homepage = "https://www.princeton.edu/~chaff/zchaff.html";
     description = "Accelerated SAT Solver from Princeton";
     mainProgram = "zchaff";
     license = licenses.mit;
