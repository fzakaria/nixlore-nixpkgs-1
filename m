From: "Callum Dunster" <cdunster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] maintainers: add cdunster
Date: Sat, 06 Apr 2024 08:30:22 +0000
Message-ID: <302040.patch.b493f65bb1f3@nixpkgs.nixlore.dev>
In-Reply-To: <302040@nixpkgs.nixlore.dev>
References: <302040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302040/commits/b493f65bb1f31ba657cf37e9a8beb25e1765b263
X-GitHub-Login: cdunster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c3f16a3e3193..67e3668f6948 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3277,6 +3277,14 @@
     github = "cdombroski";
     githubId = 244909;
   };
+  cdunster = {
+    name = "Callum Dunster";
+    github = "cdunster";
+    githubId = 5011912;
+    keys = [{
+      fingerprint = "BB44 BE38 3F8B 0972 AEBD  75EF 1493 B36E 8DE5 6165";
+    }];
+  };
   ceedubs = {
     email = "ceedubs@gmail.com";
     github = "ceedubs";
