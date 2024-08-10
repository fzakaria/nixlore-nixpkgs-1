From: "huggy" <i@huggy.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add huggy
Date: Sat, 10 Aug 2024 09:10:50 +0000
Message-ID: <333636.patch.3e663c9e9064@nixpkgs.nixlore.dev>
In-Reply-To: <333636@nixpkgs.nixlore.dev>
References: <333636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333636/commits/3e663c9e90643e10c1bbcaf895233cbbe54925a2
X-GitHub-Login: makeding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 41f9005cbc97..61843c200653 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8604,6 +8604,12 @@
     githubId = 1592375;
     name = "Walter Huf";
   };
+  huggy = {
+    email = "nixpkgs@huggy.moe";
+    github = "makeding";
+    githubId = 6511667;
+    name = "huggy";
+  };
   hughmandalidis = {
     name = "Hugh Mandalidis";
     email = "mandalidis.hugh@gmail.com";
