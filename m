From: "Vinicius Bernardino" <viniciusbernardino1@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add vncsb
Date: Tue, 19 Dec 2023 23:40:40 +0000
Message-ID: <275531.patch.427268d17e11@nixpkgs.nixlore.dev>
In-Reply-To: <275531@nixpkgs.nixlore.dev>
References: <275531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275531/commits/427268d17e11b5de4d715b4d2f162716f771be23
X-GitHub-Login: vncsb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d20aa7db61ad..6c1e99d1fbf0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19398,7 +19398,15 @@
     githubId = 13259982;
     name = "Vanessa McHale";
   };
-
+  vncsb = {
+    email = "viniciusbernardino1@hotmail.com";
+    github = "vncsb";
+    githubId = 19562240;
+    name = "Vinicius Bernardino";
+    keys = [{
+      fingerprint = "F0D3 920C 722A 541F 0CCD  66E3 A7BA BA05 3D78 E7CA";
+    }];
+  };
   voidless = {
     email = "julius.schmitt@yahoo.de";
     github = "voidIess";
