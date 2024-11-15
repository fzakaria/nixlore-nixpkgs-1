From: "Silvio Ankermann" <silvio@booq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add lykos153
Date: Fri, 15 Nov 2024 13:21:25 +0000
Message-ID: <356174.patch.3af9e3cb8e69@nixpkgs.nixlore.dev>
In-Reply-To: <356174@nixpkgs.nixlore.dev>
References: <356174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356174/commits/3af9e3cb8e6951d16930ade60e8484970c400c25
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 86c46e67bb40..bbee8d8a3525 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14184,6 +14184,17 @@
     githubId = 7910815;
     name = "Alex McGrath";
   };
+  lykos153 = {
+    email = "silvio.ankermann@cloudandheat.com";
+    github = "Lykos153";
+    githubId = 6453662;
+    name = "Silvio Ankermann";
+    keys = [
+      {
+        fingerprint = "8D47 6294 7205 541C 62A4  9C88 F422 6CA3 971C 4E97";
+      }
+    ];
+  };
   lyn = {
     name = "Lyn";
     matrix = "@lynatic:catgirl.cloud";
