From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ocamlPackages.tcslib: use minimalOCamlVersion
Date: Tue, 01 Oct 2024 13:41:35 +0000
Message-ID: <345708.patch.4bf6f8fe74d8@nixpkgs.nixlore.dev>
In-Reply-To: <345708@nixpkgs.nixlore.dev>
References: <345708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345708/commits/4bf6f8fe74d8764b89441724058de58b3f363ff6
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/tcslib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/tcslib/default.nix b/pkgs/development/ocaml-modules/tcslib/default.nix
index 2cec5ccc5e5e..a2d9ac3618a4 100644
--- a/pkgs/development/ocaml-modules/tcslib/default.nix
+++ b/pkgs/development/ocaml-modules/tcslib/default.nix
@@ -4,7 +4,7 @@ buildOasisPackage rec {
   pname = "tcslib";
   version = "0.3";
 
-  minimumOCamlVersion = "4.03.0";
+  minimalOCamlVersion = "4.03.0";
 
   src = fetchFromGitHub {
     owner  = "tcsprojects";
