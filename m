From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] licenses: Add NCBI-PD
Date: Mon, 27 May 2024 04:36:13 +0000
Message-ID: <315011.patch.e18747fd4d24@nixpkgs.nixlore.dev>
In-Reply-To: <315011@nixpkgs.nixlore.dev>
References: <315011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315011/commits/e18747fd4d244682db07514a6ac883f69a9f70d5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 361874c944599d40faf1e810a287b3c1d4d29610)
---
 lib/licenses.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index ad6922498ab4..ea23b990eb4c 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -854,6 +854,17 @@ in mkLicense lset) ({
     free = false;
   };
 
+  ncbiPd = {
+    spdxId = "NCBI-PD";
+    fullname = "NCBI Public Domain Notice";
+    # Due to United States copyright law, anything with this "license" does not have a copyright in the
+    # jurisdiction of the United States. However, other jurisdictions may assign the United States
+    # government copyright to the work, and the license explicitly states that in such a case, no license
+    # is granted. This is nonfree and nonredistributable in most jurisdictions other than the United States.
+    free = false;
+    redistributable = false;
+  };
+
   ncsa = {
     spdxId = "NCSA";
     fullName = "University of Illinois/NCSA Open Source License";
