From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] knightos-kcc: update homepage
Date: Sat, 22 Mar 2025 13:09:06 +0000
Message-ID: <392090.patch.89dd281d51c9@nixpkgs.nixlore.dev>
In-Reply-To: <392090@nixpkgs.nixlore.dev>
References: <392090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392090/commits/89dd281d51c94c71f5824148f9df22176b021106
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knightos-kcc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kn/knightos-kcc/package.nix b/pkgs/by-name/kn/knightos-kcc/package.nix
index 5505936497c7..e43d2cd29a33 100644
--- a/pkgs/by-name/kn/knightos-kcc/package.nix
+++ b/pkgs/by-name/kn/knightos-kcc/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ boost ];
 
   meta = with lib; {
-    homepage = "https://knightos.org/";
+    homepage = "https://github.com/KnightOS/kcc";
     description = "KnightOS C compiler";
     mainProgram = "kcc";
     license = licenses.gpl2Plus;
