From: "Basti" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] _1password-gui-beta: Fix build error
Date: Wed, 14 May 2025 10:23:08 +0000
Message-ID: <406990.patch.5e8ee083afaa@nixpkgs.nixlore.dev>
In-Reply-To: <406990@nixpkgs.nixlore.dev>
References: <406990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406990/commits/5e8ee083afaabc24815650ae0f3b4bbe1b1331d1
X-GitHub-Login: chillcicada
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
