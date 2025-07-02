From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.parseque: 0.2.2 -> 0.3.0
Date: Wed, 02 Jul 2025 00:50:05 +0000
Message-ID: <421650.patch.cc8c8359882e@nixpkgs.nixlore.dev>
In-Reply-To: <421650@nixpkgs.nixlore.dev>
References: <421650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421650/commits/cc8c8359882e4539b42714d387ac993e1a6c2313
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/parseque/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/coq-modules/parseque/default.nix b/pkgs/development/coq-modules/parseque/default.nix
index 386a248f91dc..a71e0d7dbfb1 100644
--- a/pkgs/development/coq-modules/parseque/default.nix
+++ b/pkgs/development/coq-modules/parseque/default.nix
@@ -21,12 +21,12 @@ with lib;
       [
         {
           cases = [ (range "8.16" "9.0") ];
-          out = "0.2.2";
+          out = "0.3.0";
         }
       ]
       null;
 
-  release."0.2.2".sha256 = "sha256-O50Rs7Yf1H4wgwb7ltRxW+7IF0b04zpfs+mR83rxT+E=";
+  release."0.3.0".sha256 = "sha256-W2eenv5Q421eVn2ubbninFmmdT875f3w/Zs7yGHUKP4=";
 
   releaseRev = v: "v${v}";
 
