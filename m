From: "Silvan Mosberger" <github@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update lib/strings-with-deps.nix
Date: Tue, 31 Dec 2024 20:40:39 +0000
Message-ID: <369776.patch.adbc2b154804@nixpkgs.nixlore.dev>
In-Reply-To: <369776@nixpkgs.nixlore.dev>
References: <369776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369776/commits/adbc2b1548041bc6e6368ab482601c606f2865af
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 lib/strings-with-deps.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/strings-with-deps.nix b/lib/strings-with-deps.nix
index e8aa41040992..900827fe0e4b 100644
--- a/lib/strings-with-deps.nix
+++ b/lib/strings-with-deps.nix
@@ -124,7 +124,7 @@ rec {
     - Ordering the dependent phases of `system.activationScripts`
     - Ordering the dependent phases of `system.userActivationScripts`
 
-    For further examples see: [NixOS activation script)(https://nixos.org/manual/nixos/stable/#sec-activation-script)
+    For further examples see: [NixOS activation script](https://nixos.org/manual/nixos/stable/#sec-activation-script)
 
   */
   textClosureList = predefined: arg:
