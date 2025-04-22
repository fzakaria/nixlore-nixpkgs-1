From: "x" <nanophilip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] eduli: harmonize description and longDescription with the other two MOE fonts
Date: Tue, 22 Apr 2025 07:48:20 +0000
Message-ID: <400765.patch.8356d4fa9eaf@nixpkgs.nixlore.dev>
In-Reply-To: <400765@nixpkgs.nixlore.dev>
References: <400765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400765/commits/8356d4fa9eaf006ecbfa6682f9a366779dbba81d
X-GitHub-Login: nanophilip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eduli/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ed/eduli/package.nix b/pkgs/by-name/ed/eduli/package.nix
index 05d8325df41a..be28fe0f40fb 100644
--- a/pkgs/by-name/ed/eduli/package.nix
+++ b/pkgs/by-name/ed/eduli/package.nix
@@ -22,13 +22,9 @@ stdenvNoCC.mkDerivation rec {
   '';
 
   meta = {
-    description = "MOE Li Font, a clerical Chinese font by the Ministry of Education, ROC (Taiwan)";
+    description = "The MOE Li font, a clerical-script-style Chinese character typeface";
     longDescription = ''
-      The MOE Li Font is a li (clerical srcipt) font
-      provided by
-      the Midistry of Education, Republic of China (Taiwan).
-      It currently includes 4,808 Chinese characters.
-      The clerical script (lishu) is an archaic style of Chinese calligraphy.
+        A clerical-script-style Chinese character typeface published by the Ministry of Education of the Republic of China (Taiwan). Clerical script is also referred to as 隸書, 隶书, or lìshū in Chinese; lệ thư or chữ lệ in Vietnamese; 예서, 隸書, or yeseo in Korean; 隷書体, れいしょたい, or reishotai in Japanese.
     '';
     homepage = "http://language.moe.gov.tw/result.aspx?classify_sn=23&subclassify_sn=436&content_sn=49";
     license = lib.licenses.cc-by-nd-30;
