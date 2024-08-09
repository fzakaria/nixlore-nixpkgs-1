From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] licenses: add rsalv2
Date: Fri, 09 Aug 2024 15:02:38 +0000
Message-ID: <333476.patch.e4b1d8176731@nixpkgs.nixlore.dev>
In-Reply-To: <333476@nixpkgs.nixlore.dev>
References: <333476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333476/commits/e4b1d8176731adabad781d91b5e9a40231825161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 333d32deded3..71de99ce5f1f 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1116,6 +1116,12 @@ lib.mapAttrs mkLicense ({
     url = "https://github.com/LBNL-ETA/Radiance/blob/master/License.txt";
   };
 
+  rsalv2 = {
+    spdxId = "RSALv2";
+    fullName = "Redis Source Available License 2.0";
+    free = false;
+  };
+
   ruby = {
     spdxId = "Ruby";
     fullName = "Ruby License";
