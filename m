From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] licenses: Add fsl-10-mit
Date: Sun, 18 Feb 2024 05:35:28 +0000
Message-ID: <289664.patch.ecef42845115@nixpkgs.nixlore.dev>
In-Reply-To: <289664@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664/commits/ecef428451153a20feedce7f502d05248582fee6
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 39d8272f7573..e1fd437122d4 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -498,6 +498,13 @@ in mkLicense lset) ({
     fullName = "GNU Free Documentation License v1.3 or later";
   };
 
+  fsl-10-mit = {
+    fullName = "Functional Source License, Version 1.0, MIT Change License";
+    url = "https://github.com/getsentry/fsl.software/blob/7a73b65596671c42fa8df81a42731cb1c226d8fa/FSL-1.0-MIT.template.md";
+    free = false;
+    redistributable = true;
+  };
+
   ffsl = {
     fullName = "Floodgap Free Software License";
     url = "https://www.floodgap.com/software/ffsl/license.html";
