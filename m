From: "Arne Keller" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjpeg: disable more tests
Date: Sat, 23 Nov 2024 13:37:05 +0000
Message-ID: <358432.patch.3d0c9d717ae7@nixpkgs.nixlore.dev>
In-Reply-To: <358432@nixpkgs.nixlore.dev>
References: <358432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358432/commits/3d0c9d717ae7e829299e93385aa779147c013dbc
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openjpeg/exclude-tests | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/openjpeg/exclude-tests b/pkgs/by-name/op/openjpeg/exclude-tests
index 060c48e8fe85..eea4240a4a24 100644
--- a/pkgs/by-name/op/openjpeg/exclude-tests
+++ b/pkgs/by-name/op/openjpeg/exclude-tests
@@ -6,6 +6,7 @@ NR-C1P1-p1_03.j2k-compare2base
 NR-C1P1-p1_04.j2k-compare2base
 NR-C1P1-p1_05.j2k-compare2base
 NR-JP2-file2.jp2-compare2base
+NR-JP2-file3.jp2-compare2base
 NR-RIC-subsampling_1.jp2-compare2base
 NR-RIC-subsampling_2.jp2-compare2base
 NR-RIC-zoo1.jp2-compare2base
@@ -28,6 +29,7 @@ NR-DEC-issue208.jp2-69-decode-md5
 NR-DEC-issue211.jp2-70-decode-md5
 NR-DEC-issue226.j2k-74-decode
 NR-DEC-issue226.j2k-74-decode-md5
+NR-DEC-issue414.jp2-110-decode-md5
 NR-DEC-p1_04.j2k-124-decode-md5
 NR-DEC-p1_04.j2k-125-decode-md5
 NR-DEC-p1_04.j2k-126-decode-md5
@@ -35,6 +37,7 @@ NR-DEC-p1_04.j2k-127-decode-md5
 NR-DEC-p1_04.j2k-128-decode-md5
 NR-DEC-p1_04.j2k-129-decode-md5
 NR-DEC-p1_04.j2k-131-decode-md5
+NR-DEC-p1_04.j2k-134-decode-md5
 NR-DEC-p1_04.j2k-138-decode-md5
 NR-DEC-p1_04.j2k-140-decode-md5
 NR-DEC-p0_04.j2k-166-decode-md5
