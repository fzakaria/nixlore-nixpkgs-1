From: "pwnwriter" <hey@pwnwriter.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add pwnwriter
Date: Fri, 09 Aug 2024 16:32:55 +0000
Message-ID: <333493.patch.8bc80c472156@nixpkgs.nixlore.dev>
In-Reply-To: <333493@nixpkgs.nixlore.dev>
References: <333493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333493/commits/8bc80c47215688e2d0e3d148ff9259deca8b988c
X-GitHub-Login: pwnwriter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0471386a3a87..de88e3b112d2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16691,6 +16691,13 @@
     github = "PhilippWoelfel";
     githubId = 19400064;
   };
+  pwnwriter = {
+    name = "Nabeen Tiwaree";
+    email = "hey@pwnwriter.xyz";
+    keys = [ { fingerprint = "B681 763F 9B5B DF27 9A13  9E0C 0544 A89B C519 20AA"; } ];
+    github = "pwnwriter";
+    githubId = 90331517;
+  };
   pyle = {
     name = "Adam Pyle";
     email = "adam@pyle.dev";
