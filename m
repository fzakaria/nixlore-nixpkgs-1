From: "renesat" <self@renesat.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] licenses: add FSL-1.1-Apache-2.0
Date: Thu, 08 Aug 2024 19:26:27 +0000
Message-ID: <333281.patch.68457546c32a@nixpkgs.nixlore.dev>
In-Reply-To: <333281@nixpkgs.nixlore.dev>
References: <333281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333281/commits/68457546c32a1185a306544078e9f493fe8ac3b8
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 67744b499d8a..302a42e96521 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -547,6 +547,13 @@ lib.mapAttrs mkLicense ({
     redistributable = true;
   };
 
+  fsl11Asl20 = {
+    fullName = "Functional Source License, Version 1.1, Apache 2.0 Future License";
+    url = "https://fsl.software/FSL-1.1-Apache-2.0.template.md";
+    free = false;
+    redistributable = true;
+  };
+
   ftl = {
     spdxId = "FTL";
     fullName = "Freetype Project License";
