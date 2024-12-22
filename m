From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] licenses: add Brother EULA
Date: Sun, 22 Dec 2024 14:11:04 +0000
Message-ID: <367380.patch.ca96b970f192@nixpkgs.nixlore.dev>
In-Reply-To: <367380@nixpkgs.nixlore.dev>
References: <367380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367380/commits/ca96b970f19202f47619d6134e41745e8a4cfb26
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 11b0314e9d70..3eac1c3f3c62 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -167,6 +167,13 @@ lib.mapAttrs mkLicense ({
     fullName = "Boost Software License 1.0";
   };
 
+  brotherEula = {
+    fullName = "Brother License Agreement";
+    url = "https://support.brother.com/g/s/agreement/English_eula/agree.html";
+    free = false;
+    redistributable = true;
+  };
+
   beerware = {
     spdxId = "Beerware";
     fullName = "Beerware License";
