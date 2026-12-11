From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wtp: 2.11.1 -> 2.11.2
Date: Fri, 11 Dec 2026 18:35:02 +0000
Message-ID: <600954.patch.eab010192a9b@nixpkgs.nixlore.dev>
In-Reply-To: <600954@nixpkgs.nixlore.dev>
References: <600954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600954/commits/eab010192a9b9355c4fb01d1b9dfedd7bdd3d818
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wt/wtp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wt/wtp/package.nix b/pkgs/by-name/wt/wtp/package.nix
index 1bbe97ece559..eac25ca4fda8 100644
--- a/pkgs/by-name/wt/wtp/package.nix
+++ b/pkgs/by-name/wt/wtp/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "wtp";
-  version = "2.11.1";
+  version = "2.11.2";
 
   src = fetchFromGitHub {
     owner = "satococoa";
     repo = "wtp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EzfFKv9FFHFldDZCkel/0IoRrrBeCTXEPANqfEp+10E=";
+    hash = "sha256-ntlPSuCCzpYC0lLUw69nCLB4zxV6yL3nxUSj+fH1Bfg=";
   };
 
   vendorHash = "sha256-46gmkf5LYMivS0h3WeDF/QEJyjWlapJcbki0utBZiKk=";
