From: "Cyril Cohen" <cohen@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.ssprove: fix
Date: Mon, 14 Apr 2025 12:04:38 +0000
Message-ID: <398555.patch.5a64923a2cf8@nixpkgs.nixlore.dev>
In-Reply-To: <398555@nixpkgs.nixlore.dev>
References: <398555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398555/commits/5a64923a2cf89f5c7f29eafc20ec96abecf2d4e7
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ssprove now depends on mathcomp-word
---
 pkgs/development/coq-modules/ssprove/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/coq-modules/ssprove/default.nix b/pkgs/development/coq-modules/ssprove/default.nix
index ca181478fedb..9c0d55d76185 100644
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
