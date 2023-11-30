From: "Zacchary Dempsey-Plante" <zacc@ztdp.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add zedseven
Date: Thu, 30 Nov 2023 12:04:01 +0000
Message-ID: <271173.patch.9d25b89a2a13@nixpkgs.nixlore.dev>
In-Reply-To: <271173@nixpkgs.nixlore.dev>
References: <271173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271173/commits/9d25b89a2a137aa8e5d84faaec5e24791a08bcaa
X-GitHub-Login: zedseven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 01cba620df17..5172340166c8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20183,6 +20183,15 @@
     githubId = 1557253;
     name = "Lennart Eichhorn";
   };
+  zedseven = {
+    name = "Zacchary Dempsey-Plante";
+    email = "zacc@ztdp.ca";
+    github = "zedseven";
+    githubId = 25164338;
+    keys = [{
+      fingerprint = "065A 0A98 FE61 E1C1 41B0  AFE7 64FA BC62 F457 2875";
+    }];
+  };
   zendo = {
     name = "zendo";
     email = "linzway@qq.com";
