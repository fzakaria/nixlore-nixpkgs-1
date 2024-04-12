From: "Jussi Kuokkanen" <jussi.kuokkanen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] kdiagram: remove licenses.gpl2
Date: Fri, 12 Apr 2024 21:42:15 +0000
Message-ID: <303718.patch.ac0dc476aa14@nixpkgs.nixlore.dev>
In-Reply-To: <303718@nixpkgs.nixlore.dev>
References: <303718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303718/commits/ac0dc476aa14b23836bb6dd840849322902a2216
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/misc/kdiagram/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/kde/misc/kdiagram/default.nix b/pkgs/kde/misc/kdiagram/default.nix
index f396db7a3378..f5d6d9d8bc58 100644
--- a/pkgs/kde/misc/kdiagram/default.nix
+++ b/pkgs/kde/misc/kdiagram/default.nix
@@ -16,5 +16,5 @@ mkKdeDerivation rec {
 
   extraNativeBuildInputs = [qttools qtsvg];
 
-  meta.license = [lib.licenses.gpl2];
+  meta.license = [lib.licenses.gpl2Only];
 }
