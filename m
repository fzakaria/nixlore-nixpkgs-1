From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/66] nixos/engelsystem: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:20 +0000
Message-ID: <381524.patch.1af5b555ee29@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/1af5b555ee296fe4116ff32e2fa4b17b8147164e
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/engelsystem.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/engelsystem.nix b/nixos/modules/services/web-apps/engelsystem.nix
index 887bee6f292a..6528d17469b2 100644
--- a/nixos/modules/services/web-apps/engelsystem.nix
+++ b/nixos/modules/services/web-apps/engelsystem.nix
@@ -85,7 +85,7 @@ in
         picture of this: in the resulting config.php file, the email.password key will be set to
         the contents of the /var/keys/engelsystem/mail file.
 
-        See https://engelsystem.de/doc/admin/configuration/ for available options.
+        See <https://engelsystem.de/doc/admin/configuration/> for available options.
 
         Note that the admin user login credentials cannot be set here - they always default to
         admin:asdfasdf. Log in and change them immediately.
