From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] nixos/acme: Add meta.tests
Date: Wed, 04 Jun 2025 12:55:50 +0000
Message-ID: <413892.patch.4bd3af5637d2@nixpkgs.nixlore.dev>
In-Reply-To: <413892@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892/commits/4bd3af5637d25207018d9919c7e55393b5355dca
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/acme/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index 58ab3623223d..0a8c6f9f953c 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -1233,6 +1233,7 @@ in
 
   meta = {
     maintainers = lib.teams.acme.members;
+    tests = { nixosTests }: nixosTests.acme;
     doc = ./default.md;
   };
 }
