From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/licenses: fix fullName case for ncbiPd
Date: Thu, 20 Jun 2024 05:52:13 +0000
Message-ID: <321164.patch.a39138313a4f@nixpkgs.nixlore.dev>
In-Reply-To: <321164@nixpkgs.nixlore.dev>
References: <321164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321164/commits/a39138313a4ff17719e0e7b62bde1236e480936f
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently that is the only license with "fullname" (all lowercase)
attribute name instead of "fullName" ("N" uppercase).
---
 lib/licenses.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 4455171e7a4f..91a2537ac065 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -910,7 +910,7 @@ in mkLicense lset) ({
 
   ncbiPd = {
     spdxId = "NCBI-PD";
-    fullname = "NCBI Public Domain Notice";
+    fullName = "NCBI Public Domain Notice";
     # Due to United States copyright law, anything with this "license" does not have a copyright in the
     # jurisdiction of the United States. However, other jurisdictions may assign the United States
     # government copyright to the work, and the license explicitly states that in such a case, no license
