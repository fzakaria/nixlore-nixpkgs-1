From: "Julian Lobbes" <julian@lobbes.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add ulinja
Date: Thu, 12 Dec 2024 21:47:58 +0000
Message-ID: <364726.patch.eb30a6b668d9@nixpkgs.nixlore.dev>
In-Reply-To: <364726@nixpkgs.nixlore.dev>
References: <364726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364726/commits/eb30a6b668d9bff9a8b06a096e6ccdd4bc016b23
X-GitHub-Login: ulinja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b7fc737a9cd4..17e9b60dee1d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23141,6 +23141,13 @@
     github = "uku3lig";
     githubId = 61147779;
   };
+  ulinja = {
+    email = "julian@lobbes.dev";
+    github = "ulinja";
+    githubId = 56582668;
+    name = "Julian Lobbes";
+    keys = [ { fingerprint = "24D9 B20A 65C2 DFB9 8E6A  754C 8EC4 6A5E 6743 3524"; } ];
+  };
   ulrikstrid = {
     email = "ulrik.strid@outlook.com";
     github = "ulrikstrid";
