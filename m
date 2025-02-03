From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kdePackages.kdialog: add meta.mainProgram
Date: Mon, 03 Feb 2025 01:03:07 +0000
Message-ID: <378982.patch.bf06b29884d5@nixpkgs.nixlore.dev>
In-Reply-To: <378982@nixpkgs.nixlore.dev>
References: <378982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378982/commits/bf06b29884d51dee8ab41139e6fb8f6902a7707b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/kdialog/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/kde/gear/kdialog/default.nix b/pkgs/kde/gear/kdialog/default.nix
index c1f96a49b1e9..53c29b1ce141 100644
--- a/pkgs/kde/gear/kdialog/default.nix
+++ b/pkgs/kde/gear/kdialog/default.nix
@@ -1,4 +1,5 @@
 { mkKdeDerivation }:
 mkKdeDerivation {
   pname = "kdialog";
+  meta.mainProgram = "kdialog";
 }
