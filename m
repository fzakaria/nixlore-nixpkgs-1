From: "Skye" <me@skye.vg>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add vgskye
Date: Mon, 16 Oct 2023 11:09:27 +0000
Message-ID: <261384.patch.6780d74c84a7@nixpkgs.nixlore.dev>
In-Reply-To: <261384@nixpkgs.nixlore.dev>
References: <261384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261384/commits/6780d74c84a763caccd25dc27170c28f48510673
X-GitHub-Login: vgskye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b6f4c16d0e56ec864c8cb44a2663ae1d2e5a42f8)
---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c06940bafbec..3c18e1434895 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16728,6 +16728,15 @@
     githubId = 245573;
     name = "Dmitry Kalinkin";
   };
+  vgskye = {
+    name = "Skye Green";
+    email = "me@skye.vg";
+    github = "vgskye";
+    githubId = 116078858;
+    keys = [{
+      fingerprint = "CDEA 7E04 69E3 0885 A754  4B05 0104 BC05 F41B 77B8";
+    }];
+  };
   victormignot = {
     email = "root@victormignot.fr";
     github = "victormignot";
