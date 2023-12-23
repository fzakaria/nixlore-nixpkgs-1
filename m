From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] lib/licenses: add smlnj
Date: Sat, 23 Dec 2023 13:16:01 +0000
Message-ID: <276302.patch.a302ae8adc0a@nixpkgs.nixlore.dev>
In-Reply-To: <276302@nixpkgs.nixlore.dev>
References: <276302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276302/commits/a302ae8adc0a9f89e5ade805e980e32b0de41eae
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 5011aad543ee..85eb7292bccf 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1051,6 +1051,11 @@ in mkLicense lset) ({
     url = "https://sources.debian.org/copyright/license/debianutils/4.9.1/";
   };
 
+  smlnj = {
+    spdxId = "SMLNJ";
+    fullName = "Standard ML of New Jersey License";
+  };
+
   sspl = {
     shortName = "SSPL";
     fullName = "Server Side Public License";
