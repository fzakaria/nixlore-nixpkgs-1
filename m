From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] nixos/tests/switch-test: enable switch-to-configuration
Date: Sun, 08 Sep 2024 05:30:23 +0000
Message-ID: <340445.patch.932903acffa8@nixpkgs.nixlore.dev>
In-Reply-To: <340445@nixpkgs.nixlore.dev>
References: <340445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340445/commits/932903acffa8f22aee23581a037f1f6289c026b8
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/switch-test.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
index 462f4247789e..84c6e90689b3 100644
--- a/nixos/tests/switch-test.nix
+++ b/nixos/tests/switch-test.nix
@@ -591,6 +591,7 @@ in {
     };
 
     other = {
+      system.switch.enable = true;
       users.mutableUsers = true;
     };
   };
