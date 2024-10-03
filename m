From: "Lee" <lee@mtftm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: Add Lee to the list of maintainers
Date: Thu, 03 Oct 2024 14:19:50 +0000
Message-ID: <346180.patch.e3668c7bdd6f@nixpkgs.nixlore.dev>
In-Reply-To: <346180@nixpkgs.nixlore.dev>
References: <346180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346180/commits/e3668c7bdd6f45852add630a25c501d4f0b3f081
X-GitHub-Login: Leetfs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4e9e663963cb..b6a999f13f17 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23876,5 +23876,12 @@
     githubId = 59917878;
     name = "Mathias Zhang";
   };
+  Lee = {
+    name = "Lee";
+    email = "lee@mtftm.com";
+    github = "Leetfs";
+    githubId = 50666532;
+    keys = [ { fingerprint = "16B6 8466 D702 DB58 D893 9F9F F524 9CF8 681F 623F"; } ];
+  };
 }
 # Keep the list alphabetically sorted.
