From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] licenses: add Brother EULA
Date: Sun, 29 Dec 2024 14:25:10 +0000
Message-ID: <369139.patch.af64541d77bc@nixpkgs.nixlore.dev>
In-Reply-To: <369139@nixpkgs.nixlore.dev>
References: <369139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369139/commits/af64541d77bce64c0e813f2ed4f7fbae84ffac3f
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
