From: "Sebastian Rutofski" <kontakt@sebastian-rutofski.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add sebrut
Date: Fri, 05 Apr 2024 19:39:28 +0000
Message-ID: <301911.patch.e89c0b6255be@nixpkgs.nixlore.dev>
In-Reply-To: <301911@nixpkgs.nixlore.dev>
References: <301911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301911/commits/e89c0b6255bec29779c708a7f5244cce04b842cd
X-GitHub-Login: SebRut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c5060e78ff0a..416b35ac421c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17766,6 +17766,17 @@
       fingerprint = "0AF6 4C3B 1F12 14B3 8C8C  5786 1FA2 DBE6 7438 7CC3";
     }];
   };
+  sebrut = {
+    email = "kontakt@sebastian-rutofski.de";
+    github = "sebrut";
+    githubId = 3962409;
+    name = "Sebastian Rutofski";
+    keys = [
+      {
+        fingerprint = "F1D4 8061 2830 3AF6 42DC  3867 C37F 3374 2A95 C547";
+      }
+    ];
+  };
   sebtm = {
     email = "mail@sebastian-sellmeier.de";
     github = "SebTM";
