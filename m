From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/profiles/hardened: add to module list
Date: Mon, 10 Feb 2025 20:17:47 +0000
Message-ID: <380985.patch.01296c3907f0@nixpkgs.nixlore.dev>
In-Reply-To: <380985@nixpkgs.nixlore.dev>
References: <380985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380985/commits/01296c3907f044bacf5fbfec7e67af622469d298
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6408c97d222f..8c1e6f32c277 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -144,6 +144,7 @@
   ./misc/passthru.nix
   ./misc/version.nix
   ./misc/wordlist.nix
+  ./profiles/hardened.nix
   ./programs/_1password-gui.nix
   ./programs/_1password.nix
   ./programs/adb.nix
