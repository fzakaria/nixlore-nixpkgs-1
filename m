From: "Aaron Bieber" <aaron@bolddaemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.merkuro: add missing dependency on qtlocation
Date: Wed, 04 Dec 2024 13:55:56 +0000
Message-ID: <361763.patch.d3f6f9a33533@nixpkgs.nixlore.dev>
In-Reply-To: <361763@nixpkgs.nixlore.dev>
References: <361763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361763/commits/d3f6f9a33533b8c44eb817545e94c3eb746cb80f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/KDE/merkuro/commit/8a29fe2c16a8da123b52a9cc804c4a92b1c610f9
(cherry picked from commit 62ccec5d8a551f8b09977815cdd877036f5df31d)
---
 pkgs/kde/gear/merkuro/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/kde/gear/merkuro/default.nix b/pkgs/kde/gear/merkuro/default.nix
index ec149aea4bf7..a6a2c70c5732 100644
--- a/pkgs/kde/gear/merkuro/default.nix
+++ b/pkgs/kde/gear/merkuro/default.nix
@@ -1,5 +1,6 @@
 {
   mkKdeDerivation,
+  qtlocation,
   qtsvg,
   libplasma,
 }:
@@ -7,6 +8,7 @@ mkKdeDerivation {
   pname = "merkuro";
 
   extraBuildInputs = [
+    qtlocation
     qtsvg
     libplasma
   ];
