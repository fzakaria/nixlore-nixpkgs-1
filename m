From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/etesync-dav: update default apiurl
Date: Sat, 23 Nov 2024 12:11:38 +0000
Message-ID: <358409.patch.b86fd8cca104@nixpkgs.nixlore.dev>
In-Reply-To: <358409@nixpkgs.nixlore.dev>
References: <358409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358409/commits/b86fd8cca104e32ae8de47fd57777833c65d282b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c5d7865d837e7a882fb137c826faf3103ca076ea)
---
 nixos/modules/services/misc/etesync-dav.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/etesync-dav.nix b/nixos/modules/services/misc/etesync-dav.nix
index 2cccc51d1fbf..d9a8a137e82e 100644
--- a/nixos/modules/services/misc/etesync-dav.nix
+++ b/nixos/modules/services/misc/etesync-dav.nix
@@ -20,7 +20,7 @@ in
 
       apiUrl = lib.mkOption {
         type = lib.types.str;
-        default = "https://api.etesync.com/";
+        default = "https://api.etebase.com/partner/etesync/";
         description = "The url to the etesync API.";
       };
 
