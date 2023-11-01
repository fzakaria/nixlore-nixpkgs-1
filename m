From: "mrtnvgr" <root@unixis.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add mrtnvgr
Date: Wed, 01 Nov 2023 03:17:45 +0000
Message-ID: <264717.patch.6a0d5a8384fd@nixpkgs.nixlore.dev>
In-Reply-To: <264717@nixpkgs.nixlore.dev>
References: <264717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264717/commits/6a0d5a8384fd520790e83d03d156be58917e54ed
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b5f97b03a312d72bc19da535a504f25db481139e)
---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 343b75f6c0e2..590c1b0f24ee 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12116,6 +12116,14 @@
     github = "MrTarantoga";
     githubId = 53876219;
   };
+  mrtnvgr = {
+    name = "Egor Martynov";
+    github = "mrtnvgr";
+    githubId = 48406064;
+    keys = [{
+      fingerprint = "6FAD DB43 D5A5 FE52 6835  0943 5B33 79E9 81EF 48B1";
+    }];
+  };
   mrVanDalo = {
     email = "contact@ingolf-wagner.de";
     github = "mrVanDalo";
