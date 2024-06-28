From: "tsandrini" <tomas.sandrini@seznam.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/licenses: add cc-by-nd-40
Date: Fri, 28 Jun 2024 12:50:32 +0000
Message-ID: <323143.patch.dd09495f645f@nixpkgs.nixlore.dev>
In-Reply-To: <323143@nixpkgs.nixlore.dev>
References: <323143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323143/commits/dd09495f645fbb840c9e6e3cbec838358b847b42
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index a608d3ec3f54..e88127206c9b 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -317,6 +317,12 @@ in mkLicense lset) ({
     free = false;
   };
 
+  cc-by-nd-40 = {
+    spdxId = "CC-BY-ND-4.0";
+    fullName = "Creative Commons Attribution-No Derivative Works v4.0";
+    free = false;
+  };
+
   cc-by-sa-10 = {
     spdxId = "CC-BY-SA-1.0";
     fullName = "Creative Commons Attribution Share Alike 1.0";
