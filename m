From: "ymstnt" <21342713+ymstnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pocket-id: rename APP_URL option according to update - v1.0.0 renamed PUBLIC_APP_URL option to APP_URL, adopt module to those changes
Date: Sun, 25 May 2025 11:41:20 +0000
Message-ID: <410768.patch.dbf49a1afb67@nixpkgs.nixlore.dev>
In-Reply-To: <410768@nixpkgs.nixlore.dev>
References: <410768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410768/commits/dbf49a1afb6785ede81640641bb9e9b5ab29374c
X-GitHub-Login: ymstnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/pocket-id.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/pocket-id.nix b/nixos/modules/services/security/pocket-id.nix
index 87c13b638dcb..0d7b6aa802e9 100644
--- a/nixos/modules/services/security/pocket-id.nix
+++ b/nixos/modules/services/security/pocket-id.nix
@@ -56,7 +56,7 @@ in
         freeformType = format.type;
 
         options = {
-          PUBLIC_APP_URL = mkOption {
+          APP_URL = mkOption {
             type = str;
             description = ''
               The URL where you will access the app.
