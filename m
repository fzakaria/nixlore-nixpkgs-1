From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib/licenses: add unrar
Date: Tue, 10 Sep 2024 23:08:13 +0000
Message-ID: <341115.patch.1ecc3f22e5e0@nixpkgs.nixlore.dev>
In-Reply-To: <341115@nixpkgs.nixlore.dev>
References: <341115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341115/commits/1ecc3f22e5e0237061531476ef8d8b4aba68fbab
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 84b2597760fd..19f0e2bd2773 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1250,6 +1250,13 @@ lib.mapAttrs mkLicense ({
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
