From: "William Boulanger" <willbou2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] element-desktop-nightly: fixed the order of the maintainers
Date: Wed, 31 Jan 2024 04:23:07 +0000
Message-ID: <285179.patch.7e1015d4ba3b@nixpkgs.nixlore.dev>
In-Reply-To: <285179@nixpkgs.nixlore.dev>
References: <285179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285179/commits/7e1015d4ba3b0a467e86d40c187418e2fd53361e
X-GitHub-Login: willbou1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b4f6ca95b744..b3f01c2ff7c8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -60,12 +60,6 @@
     See `./scripts/check-maintainer-github-handles.sh` for an example on how to work with this data.
 */
 {
-  willbou1 = {
-    name = "William Boulanger";
-    github = "willbou1";
-    email = "willbou2@gmail.com";
-    githubId = 6372967;
-  };
   _0b11stan = {
     name = "Tristan Auvinet Pinaudeau";
     email = "tristan@tic.sh";
@@ -20237,6 +20231,12 @@
       fingerprint = "DA03 D6C6 3F58 E796 AD26  E99B 366A 2940 479A 06FC";
     }];
   };
+  willbou1 = {
+    name = "William Boulanger";
+    github = "willbou1";
+    email = "willbou2@gmail.com";
+    githubId = 6372967;
+  };
   willcohen = {
     github = "willcohen";
     githubId = 5185341;
