From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/profiles/hardened: add to module list"
Date: Wed, 19 Feb 2025 16:53:50 +0000
Message-ID: <383426.patch.27b8f7af1299@nixpkgs.nixlore.dev>
In-Reply-To: <383426@nixpkgs.nixlore.dev>
References: <383426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383426/commits/27b8f7af1299c3ab169e48a22bbac501b166fa7b
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 86622e544705..14aed8fdb3af 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -145,7 +145,6 @@
   ./misc/passthru.nix
   ./misc/version.nix
   ./misc/wordlist.nix
-  ./profiles/hardened.nix
   ./programs/_1password-gui.nix
   ./programs/_1password.nix
   ./programs/adb.nix
