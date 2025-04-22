From: =?utf-8?q?Philip_D=C3=BCe?= <42211220+nanophilip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/by-name/ed/edukai/package.nix
Date: Tue, 22 Apr 2025 07:51:15 +0000
Message-ID: <400766.patch.1b2abff15cc4@nixpkgs.nixlore.dev>
In-Reply-To: <400766@nixpkgs.nixlore.dev>
References: <400766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400766/commits/1b2abff15cc45c5d2aff3942b184b397f5fea847
X-GitHub-Login: nanophilip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yueh-Shun Li <shamrocklee@posteo.net>
---
 pkgs/by-name/ed/edukai/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ed/edukai/package.nix b/pkgs/by-name/ed/edukai/package.nix
index 863b28e5275c..bb52a270a85e 100644
--- a/pkgs/by-name/ed/edukai/package.nix
+++ b/pkgs/by-name/ed/edukai/package.nix
@@ -22,7 +22,8 @@ stdenvNoCC.mkDerivation rec {
   meta = {
     description = "The MOE Kai font, a regular-script-style Chinese character typeface";
     longDescription = ''
-        A regular-script-style Chinese character typeface published by the Ministry of Education of the Republic of China (Taiwan). Regular script is also referred to as 楷書, 楷书, kǎishū, 真書, 真书, zhēnshū, 正楷, zhèngkǎi, 楷體, 楷体, kǎitǐ, 正書, 正书, or zhèngshū in Chinese; khải thư in Vietnamese; 楷書, かいしょ, or Kaisho in Japanese.
+      A regular-script-style Chinese character typeface published by the Ministry of Education of the Republic of China (Taiwan).
+      Regular script is also referred to as 楷書, 楷书, kǎishū, 真書, 真书, zhēnshū, 正楷, zhèngkǎi, 楷體, 楷体, kǎitǐ, 正書, 正书, or zhèngshū in Chinese; khải thư in Vietnamese; 楷書, かいしょ, or Kaisho in Japanese.
     '';
     homepage = "http://language.moe.gov.tw/result.aspx?classify_sn=23&subclassify_sn=436&content_sn=47";
     license = lib.licenses.cc-by-nd-30;
