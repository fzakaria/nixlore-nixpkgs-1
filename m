From: =?utf-8?q?Jo=C3=A3o_Moreira?= <joaomoreira@gmx.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add joaomoreira
Date: Tue, 07 Jan 2025 22:05:34 +0000
Message-ID: <371934.patch.48a221fff336@nixpkgs.nixlore.dev>
In-Reply-To: <371934@nixpkgs.nixlore.dev>
References: <371934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371934/commits/48a221fff3361cc0ed2a37b7928cc2d81464c1ea
X-GitHub-Login: joaoymoreira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3e1a1e1cbcfe..74009f788ac0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10935,6 +10935,13 @@
     githubId = 22916782;
     name = "Joan Massachs";
   };
+  joaomoreira = {
+    matrix = "@joaomoreira:matrix.org";
+    github = "joaoymoreira";
+    githubId = 151087767;
+    name = "João Moreira";
+    keys = [ { fingerprint = "F457 0A3A 5F89 22F8 F572  E075 EF8B F2C8 C5F4 097D"; } ];
+  };
   joaquintrinanes = {
     email = "hi@joaquint.io";
     github = "JoaquinTrinanes";
