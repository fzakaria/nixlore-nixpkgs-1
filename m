From: =?utf-8?q?Thea_Sch=C3=B6bl?= <dev@theaninova.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add theaninova
Date: Tue, 09 Jan 2024 10:34:45 +0000
Message-ID: <279791.patch.5a3b55ba70d8@nixpkgs.nixlore.dev>
In-Reply-To: <279791@nixpkgs.nixlore.dev>
References: <279791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279791/commits/5a3b55ba70d8115abea1db74b4876161186b0311
X-GitHub-Login: Theaninova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e3e9b3c8f162..7a6517233815 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18338,6 +18338,15 @@
       fingerprint = "D2A2 F0A1 E7A8 5E6F B711  DEE5 63A4 4817 A52E AB7B";
     }];
   };
+  theaninova = {
+    name = "Thea Schöbl";
+    email = "dev@theaninova.de";
+    github = "Theaninova";
+    githubId = 19289296;
+    keys = [{
+      fingerprint = "6C9E EFC5 1AE0 0131 78DE  B9C8 68FF FB1E C187 88CA";
+    }];
+  };
   the-argus = {
     email = "i.mcfarlane2002@gmail.com";
     github = "the-argus";
