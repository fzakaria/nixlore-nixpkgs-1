From: "Cyril Cohen" <cohen@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] coqPackages.ssprove: fix
Date: Tue, 15 Apr 2025 12:33:40 +0000
Message-ID: <398851.patch.3ed5a9db82f4@nixpkgs.nixlore.dev>
In-Reply-To: <398851@nixpkgs.nixlore.dev>
References: <398851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398851/commits/3ed5a9db82f42bd4305131f83b33b93a35641093
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ssprove now depends on mathcomp-word
---
 pkgs/development/coq-modules/ssprove/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/coq-modules/ssprove/default.nix b/pkgs/development/coq-modules/ssprove/default.nix
index 876a0537cb40..6212990e8cc4 100644
--- a/pkgs/development/coq-modules/ssprove/default.nix
+++ b/pkgs/development/coq-modules/ssprove/default.nix
@@ -9,6 +9,7 @@
   mathcomp-experimental-reals,
   extructures,
   deriving,
+  mathcomp-word,
 }:
 
 (mkCoqDerivation {
@@ -67,6 +68,7 @@
     mathcomp-experimental-reals
     extructures
     deriving
+    mathcomp-word
   ];
 
   meta = with lib; {
