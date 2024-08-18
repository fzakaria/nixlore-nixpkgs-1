From: "Naufal Fikri" <naufal@naufik.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add naufik
Date: Sun, 18 Aug 2024 05:46:41 +0000
Message-ID: <335519.patch.157fdcab3537@nixpkgs.nixlore.dev>
In-Reply-To: <335519@nixpkgs.nixlore.dev>
References: <335519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335519/commits/157fdcab35371352c5446f0e7a167115eaafcb24
X-GitHub-Login: naufik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b9cc3b38425e..2efa692eaafc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16462,6 +16462,13 @@
     githubId = 56316606;
     name = "Amneesh Singh";
   };
+  naufik = {
+    email = "naufal@naufik.net";
+    github = "naufik";
+    githubId = 8577904;
+    name = "Naufal Fikri";
+    keys = [ { fingerprint = "1575 D651 E31EC 6117A CF0AA C1A3B 8BBC A515 8835"; } ];
+  };
   naxdy = {
     name = "Naxdy";
     email = "naxdy@naxdy.org";
