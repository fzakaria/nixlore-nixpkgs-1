From: "vieta" <topologicrose@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib/licenses: sort xskat
Date: Wed, 22 May 2024 19:52:00 +0000
Message-ID: <313769.patch.29f441773047@nixpkgs.nixlore.dev>
In-Reply-To: <313769@nixpkgs.nixlore.dev>
References: <313769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313769/commits/29f441773047e39e77d0b17ace887e0f3284ea33
X-GitHub-Login: yVieta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 7d2a22bc25a4..77a191e8cad3 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1261,6 +1261,11 @@ in mkLicense lset) ({
     fullName = "xinetd License";
   };
 
+  xskat = {
+    spdxId = "XSkat";
+    fullName = "XSkat License";
+  };
+
   zlib = {
     spdxId = "Zlib";
     fullName = "zlib License";
@@ -1276,10 +1281,6 @@ in mkLicense lset) ({
     fullName = "Zope Public License 2.1";
   };
 
-  xskat = {
-    spdxId = "XSkat";
-    fullName = "XSkat License";
-  };
 } // {
   # TODO: remove legacy aliases
   apsl10 = {
