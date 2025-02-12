From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/66] nixos/flarum: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:21 +0000
Message-ID: <381524.patch.7c0807157d88@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/7c0807157d8883b1948c673f6696e38d7cfd1a8f
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/flarum.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/flarum.nix b/nixos/modules/services/web-apps/flarum.nix
index c466d2700b1c..c60416970a27 100644
--- a/nixos/modules/services/web-apps/flarum.nix
+++ b/nixos/modules/services/web-apps/flarum.nix
@@ -124,7 +124,7 @@ in
       description = ''
         Create the database and database user locally, and run installation.
 
-        WARNING: Due to https://github.com/flarum/framework/issues/4018, this option is set
+        WARNING: Due to <https://github.com/flarum/framework/issues/4018>, this option is set
         to false by default. The 'flarum install' command may delete existing database tables.
         Only set this to true if you are certain you are working with a fresh, empty database.
       '';
