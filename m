From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/licenses: add unrar
Date: Sat, 20 Jul 2024 16:45:49 +0000
Message-ID: <328698.patch.864145c149e6@nixpkgs.nixlore.dev>
In-Reply-To: <328698@nixpkgs.nixlore.dev>
References: <328698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328698/commits/864145c149e659b4631954ab407470f98dd28e87
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index eef9c6706886..eab50f70eee6 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1223,6 +1223,13 @@ in mkLicense lset) ({
     fullName = "The Unlicense";
   };
 
+  unrar = {
+    fullName = "UnRAR - free utility for RAR archives: License for use and distribution of FREEWARE version";
+    url = "https://www.rarlab.com/rar/unrarsrc-7.0.9.tar.gz";
+    free = false;
+    redistributable = true;
+  };
+
   upl = {
     spdxId = "UPL-1.0";
     fullName = "Universal Permissive License";
