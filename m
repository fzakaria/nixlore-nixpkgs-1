From: "Sandeep Patel" <96694484+sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/fprintd: add elanmoc2 support
Date: Mon, 09 Dec 2024 15:21:38 +0000
Message-ID: <363609.patch.780f2002ebe8@nixpkgs.nixlore.dev>
In-Reply-To: <363609@nixpkgs.nixlore.dev>
References: <363609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363609/commits/780f2002ebe8b6b9a93db29c565a0654d3b42be4
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/fprintd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/fprintd.nix b/nixos/modules/services/security/fprintd.nix
index 9fcaf1d21f45..27c857a8eef9 100644
--- a/nixos/modules/services/security/fprintd.nix
+++ b/nixos/modules/services/security/fprintd.nix
@@ -56,7 +56,7 @@ in
 
       elanmoc2 = {
 
-        enable = mkEnableOption "Compile elanmoc2 to enable support for 04f3:0c00 fingerprint reader";
+        enable = lib.mkEnableOption "Compile elanmoc2 to enable support for 04f3:0c00 fingerprint reader";
 
       };
     };
