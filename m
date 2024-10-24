From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lib/licenses: introduce MIT-CMU license
Date: Thu, 24 Oct 2024 03:32:31 +0000
Message-ID: <350832.patch.fa3075a22d79@nixpkgs.nixlore.dev>
In-Reply-To: <350832@nixpkgs.nixlore.dev>
References: <350832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350832/commits/fa3075a22d795d1a55e50e811cecb483aed5b474
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index fb7b6c2e837f..495823c90a35 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -890,6 +890,11 @@ lib.mapAttrs mkLicense ({
     fullName = "MIT License";
   };
 
+  mit-cmu = {
+    spdxId = "MIT-CMU";
+    fullName = "CMU License";
+  };
+
   mit-feh = {
     spdxId = "MIT-feh";
     fullName = "feh License";
