From: "joyfulcat" <121145249+joyfulcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] Update pkgs/applications/networking/browsers/waterfox/default.nix
Date: Mon, 10 Mar 2025 13:07:48 +0000
Message-ID: <388679.patch.7f97226d5fe5@nixpkgs.nixlore.dev>
In-Reply-To: <388679@nixpkgs.nixlore.dev>
References: <388679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388679/commits/7f97226d5fe5056daaccb88799f227bfa244d7d3
X-GitHub-Login: joyfulcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 .../applications/networking/browsers/waterfox/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/waterfox/default.nix b/pkgs/applications/networking/browsers/waterfox/default.nix
index 08507e1ce1c4..9e59a4231543 100644
--- a/pkgs/applications/networking/browsers/waterfox/default.nix
+++ b/pkgs/applications/networking/browsers/waterfox/default.nix
@@ -207,11 +207,11 @@ stdenv.mkDerivation rec {
     )
   '';
 
-  meta = with lib; {
-    description = "A privacy-focused, multi-platform web browser";
+  meta =  {
+    description = "Privacy-focused, multi-platform web browser";
     homepage = "https://www.waterfox.net/";
-    license = licenses.mpl20;
+    license = lib.licenses.mpl20;
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ joyfulcat ];
+    maintainers = with lib.maintainers; [ joyfulcat ];
   };
 }
