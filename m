From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] licenses: add fsl-10-mit
Date: Thu, 15 Feb 2024 20:36:40 +0000
Message-ID: <289131.patch.47670df033ee@nixpkgs.nixlore.dev>
In-Reply-To: <289131@nixpkgs.nixlore.dev>
References: <289131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289131/commits/47670df033ee9b1cb95349366852c0933a492d26
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 39d8272f7573..579c19d11018 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -498,6 +498,12 @@ in mkLicense lset) ({
     fullName = "GNU Free Documentation License v1.3 or later";
   };
 
+  fsl-10-mit = {
+    fullName = "Functional Source License, Version 1.0, MIT Change License";
+    url = "https://github.com/getsentry/fsl.software/blob/main/FSL-1.0-MIT.template.md";
+    free = false;
+  };
+
   ffsl = {
     fullName = "Floodgap Free Software License";
     url = "https://www.floodgap.com/software/ffsl/license.html";
