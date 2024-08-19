From: "Alexander Ben Nasrallah" <me@abn.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.licenses: add CockroachDB Community License Agreement
Date: Mon, 19 Aug 2024 09:37:07 +0000
Message-ID: <335770.patch.79b28e837273@nixpkgs.nixlore.dev>
In-Reply-To: <335770@nixpkgs.nixlore.dev>
References: <335770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335770/commits/79b28e837273286eb3c22ca0c0d886bfc3af3288
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 67744b499d8a..2e1785dd98f4 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -403,6 +403,12 @@ lib.mapAttrs mkLicense ({
     fullName  = "CeCILL-C Free Software License Agreement";
   };
 
+  cockroachdb-community-license = {
+    fullName = "CockroachDB Community License Agreement";
+    url = "https://www.cockroachlabs.com/cockroachdb-community-license/";
+    free = false;
+  };
+
   cpal10 = {
     spdxId = "CPAL-1.0";
     fullName = "Common Public Attribution License 1.0";
