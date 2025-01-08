From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pam: fixup refactor
Date: Wed, 08 Jan 2025 22:52:11 +0000
Message-ID: <372238.patch.b6fe803517cb@nixpkgs.nixlore.dev>
In-Reply-To: <372238@nixpkgs.nixlore.dev>
References: <372238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372238/commits/b6fe803517cbfb476f0b72266133df54374d5862
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 280ef183068b..60a309c62028 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -1191,7 +1191,7 @@ in
 
       control = lib.mkOption {
         default = "sufficient";
-        type = lib.types.enum [ "required" "requisite" "sufficient" "lib.optional" ];
+        type = lib.types.enum [ "required" "requisite" "sufficient" "optional" ];
         description = ''
           This option sets pam "control".
           If you want to have multi factor authentication, use "required".
