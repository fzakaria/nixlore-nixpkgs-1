From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/30] byzanz: update homepage
Date: Sat, 23 Mar 2024 20:47:02 +0000
Message-ID: <298443.patch.72d90d952653@nixpkgs.nixlore.dev>
In-Reply-To: <298443@nixpkgs.nixlore.dev>
References: <298443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298443/commits/72d90d9526530c076045d00ea375f22d9c25838c
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/byzanz/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/byzanz/default.nix b/pkgs/applications/video/byzanz/default.nix
index e3a97197d104..edf3610dcdb3 100644
--- a/pkgs/applications/video/byzanz/default.nix
+++ b/pkgs/applications/video/byzanz/default.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation {
 
   meta = with lib; {
     description = "Tool to record a running X desktop to an animation suitable for presentation in a web browser";
-    homepage = "https://github.com/GNOME/byzanz";
+    homepage = "https://gitlab.gnome.org/Archive/byzanz";
     license = licenses.gpl3;
     platforms = platforms.linux;
     maintainers = [ ];
