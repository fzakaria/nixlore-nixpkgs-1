From: "Steve Streza" <steve@stevestreza.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add stevestreza
Date: Sat, 21 Dec 2024 22:35:17 +0000
Message-ID: <367227.patch.efe29687afdb@nixpkgs.nixlore.dev>
In-Reply-To: <367227@nixpkgs.nixlore.dev>
References: <367227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367227/commits/efe29687afdb726ace952caf9a015427da9afea6
X-GitHub-Login: sarahstreza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1ebcd16a4c0e..2b31bee5da97 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21631,6 +21631,13 @@
     githubId = 853468;
     name = "Steven Roose";
   };
+  stevestreza = {
+    email = "nixpkgs@stevestreza.com";
+    github = "stevestreza";
+    githubId = 28552;
+    name = "Steve Streza";
+    keys = [ { fingerprint = "DFED 4E42 34E7 348C 57D4  6568 C4DC 30F8 5ABC 6FA1"; } ];
+  };
   stianlagstad = {
     email = "stianlagstad@gmail.com";
     github = "stianlagstad";
