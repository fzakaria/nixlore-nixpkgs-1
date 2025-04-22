From: =?utf-8?q?Philip_D=C3=BCe?= <42211220+nanophilip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/by-name/ed/eduli/package.nix
Date: Tue, 22 Apr 2025 07:48:21 +0000
Message-ID: <400765.patch.65855e29847f@nixpkgs.nixlore.dev>
In-Reply-To: <400765@nixpkgs.nixlore.dev>
References: <400765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400765/commits/65855e29847f04541e65ddcd63cbb1c0420177c1
X-GitHub-Login: nanophilip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yueh-Shun Li <shamrocklee@posteo.net>
---
 pkgs/by-name/ed/eduli/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ed/eduli/package.nix b/pkgs/by-name/ed/eduli/package.nix
index be28fe0f40fb..2e12b165ac69 100644
--- a/pkgs/by-name/ed/eduli/package.nix
+++ b/pkgs/by-name/ed/eduli/package.nix
@@ -24,7 +24,8 @@ stdenvNoCC.mkDerivation rec {
   meta = {
     description = "The MOE Li font, a clerical-script-style Chinese character typeface";
     longDescription = ''
-        A clerical-script-style Chinese character typeface published by the Ministry of Education of the Republic of China (Taiwan). Clerical script is also referred to as 隸書, 隶书, or lìshū in Chinese; lệ thư or chữ lệ in Vietnamese; 예서, 隸書, or yeseo in Korean; 隷書体, れいしょたい, or reishotai in Japanese.
+      A clerical-script-style Chinese character typeface published by the Ministry of Education of the Republic of China (Taiwan).
+      Clerical script is also referred to as 隸書, 隶书, or lìshū in Chinese; lệ thư or chữ lệ in Vietnamese; 예서, 隸書, or yeseo in Korean; 隷書体, れいしょたい, or reishotai in Japanese.
     '';
     homepage = "http://language.moe.gov.tw/result.aspx?classify_sn=23&subclassify_sn=436&content_sn=49";
     license = lib.licenses.cc-by-nd-30;
