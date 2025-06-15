From: "Felix Salcher" <dev.felix.salcher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] add myself to maintainers
Date: Sun, 15 Jun 2025 15:42:10 +0000
Message-ID: <417003.patch.4df17c1e4473@nixpkgs.nixlore.dev>
In-Reply-To: <417003@nixpkgs.nixlore.dev>
References: <417003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417003/commits/4df17c1e4473dc66a5fed05ef7259566441664c4
X-GitHub-Login: salfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c45018a4b839..5b6eecf12703 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22075,6 +22075,12 @@
     githubId = 78461130;
     keys = [ { fingerprint = "CA52 EE7B E681 720E 32B6  6792 FE52 FD65 B76E 4751"; } ];
   };
+  salfel = {
+    name = "Felix Salcher";
+    email = "dev.felix.salcher@gmail.com";
+    github = "salfel";
+    githubId = 120563991;
+  };
   samalws = {
     email = "sam@samalws.com";
     name = "Sam Alws";
