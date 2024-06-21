From: "Moritz Hedtke" <moritz.hedtke@stud.tu-darmstadt.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/step-ca: remove mohe2015 as maintainer
Date: Fri, 21 Jun 2024 10:44:00 +0000
Message-ID: <321477.patch.ca0a8eb9a83b@nixpkgs.nixlore.dev>
In-Reply-To: <321477@nixpkgs.nixlore.dev>
References: <321477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321477/commits/ca0a8eb9a83b17057820d9ad76e64cbd6d092d87
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/step-ca.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
index e9195fbd5160..43bc402e7818 100644
--- a/nixos/modules/services/security/step-ca.nix
+++ b/nixos/modules/services/security/step-ca.nix
@@ -4,7 +4,7 @@ let
   settingsFormat = (pkgs.formats.json { });
 in
 {
-  meta.maintainers = with lib.maintainers; [ mohe2015 ];
+  meta.maintainers = with lib.maintainers; [ ];
 
   options = {
     services.step-ca = {
