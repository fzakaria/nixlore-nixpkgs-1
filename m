From: "Adrien Langou" <adrien.langou@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers: add rookeur
Date: Fri, 29 Dec 2023 00:54:10 +0000
Message-ID: <277443.patch.97d54488e07e@nixpkgs.nixlore.dev>
In-Reply-To: <277443@nixpkgs.nixlore.dev>
References: <277443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277443/commits/97d54488e07edd959e918bde08585c912f2c1390
X-GitHub-Login: Rookeur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b9bb9723c80a..64521a294bf8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16627,6 +16627,15 @@
     githubId = 1312525;
     name = "Rongcui Dong";
   };
+  rookeur = {
+    email = "adrien.langou@hotmail.com";
+    github = "Rookeur";
+    githubId = 57438432;
+    name = "Adrien Langou";
+    keys = [{
+      fingerprint = "3B8F FC41 0094 2CB4 5A2A  7DF2 5A44 DA8F 9071 91B0";
+    }];
+  };
   roosemberth = {
     email = "roosembert.palacios+nixpkgs@posteo.ch";
     matrix = "@roosemberth:orbstheorem.ch";
