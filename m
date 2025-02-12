From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/66] nixos/screego: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:33 +0000
Message-ID: <381524.patch.e5d730ba77d8@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/e5d730ba77d804239ce6ceafbc569e00ae093384
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/screego.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/screego.nix b/nixos/modules/services/web-apps/screego.nix
index 9258e63c5d47..f692c7ff7958 100644
--- a/nixos/modules/services/web-apps/screego.nix
+++ b/nixos/modules/services/web-apps/screego.nix
@@ -50,7 +50,7 @@ in
         Screego settings passed as Nix attribute set, they will be merged with
         the defaults. Settings will be passed as environment variables.
 
-        See https://screego.net/#/config for possible values
+        See <https://screego.net/#/config> for possible values
       '';
       default = defaultSettings;
       example = {
