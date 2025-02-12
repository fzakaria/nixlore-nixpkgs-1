From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/66] nixos/cryptpad: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:17 +0000
Message-ID: <381524.patch.b92b52a20604@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/b92b52a20604a31bd12340c22eab13dc14a58d43
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/cryptpad.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
index 5f308f6e0a34..f2493d57e3cf 100644
--- a/nixos/modules/services/web-apps/cryptpad.nix
+++ b/nixos/modules/services/web-apps/cryptpad.nix
@@ -51,7 +51,7 @@ in
     settings = mkOption {
       description = ''
         Cryptpad configuration settings.
-        See https://github.com/cryptpad/cryptpad/blob/main/config/config.example.js for a more extensive
+        See <https://github.com/cryptpad/cryptpad/blob/main/config/config.example.js> for a more extensive
         reference documentation.
         Test your deployed instance through `https://<domain>/checkup/`.
       '';
