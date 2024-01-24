From: "NinjaFB" <oscar@oronberg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add ninjafb
Date: Wed, 24 Jan 2024 05:00:25 +0000
Message-ID: <283395.patch.fc1749e01c6a@nixpkgs.nixlore.dev>
In-Reply-To: <283395@nixpkgs.nixlore.dev>
References: <283395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283395/commits/fc1749e01c6ae36322537c6581a8b59550dc00b6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5f4a326244e68adcf1ad27b1eb9a8b3dd15f2423)
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9153b67018f2..7be79b2f57b3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13054,6 +13054,12 @@
       fingerprint = "9B1A 7906 5D2F 2B80 6C8A  5A1C 7D2A CDAF 4653 CF28";
     }];
   };
+  ninjafb = {
+    email = "oscar@oronberg.com";
+    github = "NinjaFB";
+    githubId = 54169044;
+    name = "NinjaFB";
+  };
   nintron = {
     email = "nintron@sent.com";
     github = "Nintron27";
