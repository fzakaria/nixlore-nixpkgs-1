From: =?utf-8?q?Philip_D=C3=BCe?= <42211220+nanophilip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/by-name/ed/eduli/package.nix
Date: Tue, 22 Apr 2025 07:48:22 +0000
Message-ID: <400765.patch.86c7ce749bd0@nixpkgs.nixlore.dev>
In-Reply-To: <400765@nixpkgs.nixlore.dev>
References: <400765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400765/commits/86c7ce749bd012eca400601d130f9d5a5d44017c
X-GitHub-Login: nanophilip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yueh-Shun Li <shamrocklee@posteo.net>
---
 pkgs/by-name/ed/eduli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ed/eduli/package.nix b/pkgs/by-name/ed/eduli/package.nix
index 2e12b165ac69..6d299d0f8188 100644
--- a/pkgs/by-name/ed/eduli/package.nix
+++ b/pkgs/by-name/ed/eduli/package.nix
@@ -22,7 +22,7 @@ stdenvNoCC.mkDerivation rec {
   '';
 
   meta = {
-    description = "The MOE Li font, a clerical-script-style Chinese character typeface";
+    description = "MOE Li font, a clerical-script-style Chinese character typeface";
     longDescription = ''
       A clerical-script-style Chinese character typeface published by the Ministry of Education of the Republic of China (Taiwan).
       Clerical script is also referred to as 隸書, 隶书, or lìshū in Chinese; lệ thư or chữ lệ in Vietnamese; 예서, 隸書, or yeseo in Korean; 隷書体, れいしょたい, or reishotai in Japanese.
