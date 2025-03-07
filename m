From: "n" <twohexed@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services.emacs.enable description update
Date: Fri, 07 Mar 2025 17:14:28 +0000
Message-ID: <387966.patch.40bf7f9b240c@nixpkgs.nixlore.dev>
In-Reply-To: <387966@nixpkgs.nixlore.dev>
References: <387966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387966/commits/40bf7f9b240c48ff36fbefb28c1e10846c17475c
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove `, whatever its value.` because it makes the sentence a confusing
---
 nixos/modules/services/editors/emacs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/editors/emacs.nix b/nixos/modules/services/editors/emacs.nix
index 93c814acad2e..50bca3596032 100644
--- a/nixos/modules/services/editors/emacs.nix
+++ b/nixos/modules/services/editors/emacs.nix
@@ -26,7 +26,7 @@ in
       description = ''
         Whether to enable a user service for the Emacs daemon. Use `emacsclient` to connect to the
         daemon. If `true`, {var}`services.emacs.install` is
-        considered `true`, whatever its value.
+        considered `true`.
       '';
     };
 
