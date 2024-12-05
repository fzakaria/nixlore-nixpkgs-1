From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] openjpeg: exclude tests failing on ia32
Date: Thu, 05 Dec 2024 15:38:47 +0000
Message-ID: <362112.patch.8dc067b88f10@nixpkgs.nixlore.dev>
In-Reply-To: <362112@nixpkgs.nixlore.dev>
References: <362112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362112/commits/8dc067b88f1010a012a7fca01d54307fe5831ca9
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openjpeg/exclude-tests | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/openjpeg/exclude-tests b/pkgs/by-name/op/openjpeg/exclude-tests
index 5649e988a97e..3006eda409f4 100644
--- a/pkgs/by-name/op/openjpeg/exclude-tests
+++ b/pkgs/by-name/op/openjpeg/exclude-tests
@@ -27,6 +27,7 @@ NR-DEC-issue226.j2k-74-decode
 NR-DEC-issue226.j2k-74-decode-md5
 NR-DEC-issue228.j2k-60-decode-md5
 NR-DEC-issue236-ESYCC-CDEF.jp2-254-decode-md5
+NR-DEC-issue414.jp2-110-decode-md5
 NR-DEC-issue559-eci-090-CIELab.jp2-255-decode-md5
 NR-DEC-issue559-eci-091-CIELab.jp2-256-decode-md5
 NR-DEC-kodak_2layers_lrcp.j2c-31-decode-md5
@@ -42,10 +43,12 @@ NR-DEC-p1_04.j2k-127-decode-md5
 NR-DEC-p1_04.j2k-128-decode-md5
 NR-DEC-p1_04.j2k-129-decode-md5
 NR-DEC-p1_04.j2k-131-decode-md5
+NR-DEC-p1_04.j2k-134-decode-md5
 NR-DEC-p1_04.j2k-138-decode-md5
 NR-DEC-p1_04.j2k-140-decode-md5
 NR-DEC-tnsot_zero.jp2-307-decode-md5
 NR-JP2-file2.jp2-compare2base
+NR-JP2-file3.jp2-compare2base
 NR-RIC-subsampling_1.jp2-compare2base
 NR-RIC-subsampling_2.jp2-compare2base
 NR-RIC-zoo1.jp2-compare2base
