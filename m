From: "Elliot Cameron" <nixpkgs-commits@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] licenses.rsal2: add Redis Source Available License 2.0
Date: Fri, 22 Dec 2023 18:16:44 +0000
Message-ID: <276096.patch.9a503b59790e@nixpkgs.nixlore.dev>
In-Reply-To: <276096@nixpkgs.nixlore.dev>
References: <276096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276096/commits/9a503b59790edcb39dcb6f59b8329941230bed66
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 39d8272f7573..1bab55794223 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1034,6 +1034,12 @@ in mkLicense lset) ({
     url = "https://qwt.sourceforge.io/qwtlicense.html";
   };
 
+  rsal2 = {
+    fullName = "Redis Source Available License 2.0";
+    url = "https://redis.com/legal/rsalv2-agreement";
+    free = false;
+  };
+
   ruby = {
     spdxId = "Ruby";
     fullName = "Ruby License";
