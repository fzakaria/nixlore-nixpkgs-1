From: "duvetfall" <git@myxa.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] maintainers: add duvetfall
Date: Sun, 28 Apr 2024 23:36:51 +0000
Message-ID: <307584.patch.3c91948a7a99@nixpkgs.nixlore.dev>
In-Reply-To: <307584@nixpkgs.nixlore.dev>
References: <307584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307584/commits/3c91948a7a99f8ccc9fddc06aba82005ec42ea35
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 789da06a6adc..673a6abd767c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5508,6 +5508,10 @@
       fingerprint = "9484 44FC E03B 05BA 5AB0  591E C37B 1C1D 44C7 86EE";
     }];
   };
+  duvetfall = {
+    name = "Darya Mukhina";
+    email = "nix@myxa.me";
+  };
   dvn0 = {
     email = "git@dvn.me";
     github = "dvn0";
