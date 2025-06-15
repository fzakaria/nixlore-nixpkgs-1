From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixos/postfix: add maintainers
Date: Sun, 15 Jun 2025 01:08:32 +0000
Message-ID: <416840.patch.791dcff3a9f4@nixpkgs.nixlore.dev>
In-Reply-To: <416840@nixpkgs.nixlore.dev>
References: <416840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416840/commits/791dcff3a9f46fe583462b8169c8c71d6d246236
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/postfix.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index 8751fad89145..35a1a8286662 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -340,6 +340,11 @@ in
 
 {
 
+  meta.maintainers = with lib.maintainers; [
+    dotlambda
+    hexa
+  ];
+
   ###### interface
 
   options = {
