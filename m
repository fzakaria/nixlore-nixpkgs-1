From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] maintainers: add tetov
Date: Thu, 27 Feb 2025 23:09:37 +0000
Message-ID: <385666.patch.809e00947082@nixpkgs.nixlore.dev>
In-Reply-To: <385666@nixpkgs.nixlore.dev>
References: <385666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385666/commits/809e00947082f9ebff287caa1b693dd1832b72da
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b14f78609e47..6dea01fa8860 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21519,6 +21519,13 @@
     githubId = 886074;
     name = "Matthieu Coudron";
   };
+  tetov = {
+    email = "anton@tetov.se";
+    github = "tetov";
+    githubId = 14882117;
+    keys = [ { fingerprint = "2B4D 0035 AFF0 F7DA CE5B  29D7 337D DB57 4A88 34DB"; } ];
+    name = "Anton Tetov";
+  };
   teutat3s = {
     email = "teutates@mailbox.org";
     matrix = "@teutat3s:pub.solar";
