From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/66] nixos/uhub: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:20:50 +0000
Message-ID: <381524.patch.2d05cdce290f@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/2d05cdce290f4be263a34633275c5aae5d584b5b
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/uhub.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/uhub.nix b/nixos/modules/services/misc/uhub.nix
index befebdc20cdb..7e9130c8ff4d 100644
--- a/nixos/modules/services/misc/uhub.nix
+++ b/nixos/modules/services/misc/uhub.nix
@@ -46,7 +46,7 @@ in
               inherit (settingsFormat) type;
               description = ''
                 Configuration of uhub.
-                See https://www.uhub.org/doc/config.php for a list of options.
+                See <https://www.uhub.org/doc/config.php> for a list of options.
               '';
               default = { };
               example = {
