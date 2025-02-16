From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.owee: bump minimal ocaml version
Date: Sun, 16 Feb 2025 01:46:22 +0000
Message-ID: <382464.patch.fb0203da2a3b@nixpkgs.nixlore.dev>
In-Reply-To: <382464@nixpkgs.nixlore.dev>
References: <382464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382464/commits/fb0203da2a3b593013a5c9afeda5dc2a92376c11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/owee/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/owee/default.nix b/pkgs/development/ocaml-modules/owee/default.nix
index 7807eeb23852..ff25ec635c61 100644
--- a/pkgs/development/ocaml-modules/owee/default.nix
+++ b/pkgs/development/ocaml-modules/owee/default.nix
@@ -5,7 +5,7 @@
 }:
 
 buildDunePackage rec {
-  minimalOCamlVersion = "4.06";
+  minimalOCamlVersion = "4.08";
   pname = "owee";
   version = "0.8";
 
