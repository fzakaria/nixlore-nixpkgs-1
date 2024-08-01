From: "Denis Lavrushko" <dlavrushko@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add behoof4mind
Date: Thu, 01 Aug 2024 19:33:46 +0000
Message-ID: <331587.patch.2867f4106d27@nixpkgs.nixlore.dev>
In-Reply-To: <331587@nixpkgs.nixlore.dev>
References: <331587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331587/commits/2867f4106d2733f4c0311fa120e2c06601f5d9b3
X-GitHub-Login: behoof4mind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7bde8b255e05..a4d82c7f6952 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2424,6 +2424,13 @@
     github = "beezow";
     githubId = 42082156;
   };
+  behoof4mind = {
+    name = "Denis Lavrushko";
+    email = "dlavrushko@protonmail.com";
+    github = "behoof4mind";
+    githubId = 9162748;
+    keys = [ { fingerprint = "F4B6 7C35 BD08 6C48 32C4  3140 4B5E 6DEB F81C EFB6"; } ];
+  };
   bendlas = {
     email = "herwig@bendlas.net";
     matrix = "@bendlas:matrix.org";
