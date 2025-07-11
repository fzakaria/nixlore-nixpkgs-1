From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] Update nixos/modules/services/networking/rustical.nix
Date: Fri, 11 Jul 2025 00:00:47 +0000
Message-ID: <424188.patch.166a51f56954@nixpkgs.nixlore.dev>
In-Reply-To: <424188@nixpkgs.nixlore.dev>
References: <424188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424188/commits/166a51f56954385ce300dfe6892153dd00337233
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 nixos/modules/services/networking/rustical.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/rustical.nix b/nixos/modules/services/networking/rustical.nix
index eca7b7edddd0..e2edd7bf54ee 100644
--- a/nixos/modules/services/networking/rustical.nix
+++ b/nixos/modules/services/networking/rustical.nix
@@ -176,7 +176,7 @@ in
       tmpfiles.settings.rustical."${cfg.dataDir}".d = mkIf (cfg.dataDir != "/var/lib/rustical") {
         inherit (cfg) user group;
 
-        mode = "0755";
+        mode = "0750";
       };
     };
   };
