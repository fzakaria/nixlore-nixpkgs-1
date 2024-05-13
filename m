From: "DataHearth" <dev@antoine-langlois.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.licenses: add fsl11Mit
Date: Mon, 13 May 2024 13:19:44 +0000
Message-ID: <311361.patch.e192bb2c067c@nixpkgs.nixlore.dev>
In-Reply-To: <311361@nixpkgs.nixlore.dev>
References: <311361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311361/commits/e192bb2c067cbaefa6099f94f6c29830a4510527
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 49c7a4a353ec..39dab89862fd 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -524,6 +524,11 @@ in mkLicense lset) ({
     fullName = "Unspecified free software license";
   };
 
+  fsl11Mit = {
+    fullName = "Functional Source License, Version 1.1, MIT Future License";
+    spdxId = "FSL-1.1-MIT";
+  };
+
   ftl = {
     spdxId = "FTL";
     fullName = "Freetype Project License";
