From: "Aaron Bieber" <aaron@bolddaemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.merkuro: add missing dependency on qtlocation
Date: Wed, 20 Nov 2024 17:37:48 +0000
Message-ID: <357610.patch.62ccec5d8a55@nixpkgs.nixlore.dev>
In-Reply-To: <357610@nixpkgs.nixlore.dev>
References: <357610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357610/commits/62ccec5d8a551f8b09977815cdd877036f5df31d
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/KDE/merkuro/commit/8a29fe2c16a8da123b52a9cc804c4a92b1c610f9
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
