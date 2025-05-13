From: "Basti" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _1password-gui-beta: Fix build error
Date: Tue, 13 May 2025 14:04:29 +0000
Message-ID: <406760.patch.0418326c8f20@nixpkgs.nixlore.dev>
In-Reply-To: <406760@nixpkgs.nixlore.dev>
References: <406760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406760/commits/0418326c8f207d6600b9378e7407c5099fb715be
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"error: function 'anonymous lambda' called with unexpected argument 'polkitPolicyOwners'"
---
 pkgs/by-name/_1/_1password-gui-beta/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/_1/_1password-gui-beta/package.nix b/pkgs/by-name/_1/_1password-gui-beta/package.nix
index 9c95e4f99039..e302dfbeab7b 100644
--- a/pkgs/by-name/_1/_1password-gui-beta/package.nix
+++ b/pkgs/by-name/_1/_1password-gui-beta/package.nix
@@ -1,4 +1,4 @@
-{ _1password-gui }:
+{ _1password-gui, ... }:
 _1password-gui.override {
   channel = "beta";
 }
