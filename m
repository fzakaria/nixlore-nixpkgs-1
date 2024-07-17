From: "Nishimara" <admin@abdulakh.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] fix formatting
Date: Wed, 17 Jul 2024 12:34:04 +0000
Message-ID: <327903.patch.45cee2fb57aa@nixpkgs.nixlore.dev>
In-Reply-To: <327903@nixpkgs.nixlore.dev>
References: <327903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327903/commits/45cee2fb57aa8512e46b0feff30f32286bbaab0d
X-GitHub-Login: Nishimara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/zapret.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/zapret.nix b/nixos/modules/services/networking/zapret.nix
index 826d41418bf0..e6ff82d07710 100644
--- a/nixos/modules/services/networking/zapret.nix
+++ b/nixos/modules/services/networking/zapret.nix
@@ -20,7 +20,7 @@ in {
       '';
 
       description = "
-        Rules for zapret to work. Run ```bash nix-shell -p zapret --command blockcheck``` to get values to pass here.
+        Rules for zapret to work. Run ```nix-shell -p zapret --command blockcheck``` to get values to pass here.
 
         Config example can be found here https://github.com/bol-van/zapret/blob/master/config
       ";
