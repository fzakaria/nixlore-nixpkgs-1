From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/oncall: Fix LDAP mapping
Date: Tue, 20 May 2025 04:00:32 +0000
Message-ID: <408939.patch.d86afdcecae3@nixpkgs.nixlore.dev>
In-Reply-To: <408939@nixpkgs.nixlore.dev>
References: <408939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408939/commits/d86afdcecae3524130f237bd1ab73a806587ef37
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a9cd899ac58cd371b431fbe3839a1cee1d201e2)
---
 nixos/tests/web-apps/oncall.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/web-apps/oncall.nix b/nixos/tests/web-apps/oncall.nix
index 295bdd8fa308..5fb765be6806 100644
--- a/nixos/tests/web-apps/oncall.nix
+++ b/nixos/tests/web-apps/oncall.nix
@@ -45,7 +45,7 @@ in
               username = "uid";
               full_name = "cn";
               email = "mail";
-              mobile = "telephoneNumber";
+              call = "telephoneNumber";
               sms = "mobile";
             };
           };
