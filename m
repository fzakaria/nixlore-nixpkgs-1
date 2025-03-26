From: "pancho horrillo" <pancho@pancho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add panchoh
Date: Wed, 26 Mar 2025 20:56:57 +0000
Message-ID: <393504.patch.fde736110fca@nixpkgs.nixlore.dev>
In-Reply-To: <393504@nixpkgs.nixlore.dev>
References: <393504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393504/commits/fde736110fca7d1b227c51b6224a2b560e48fe12
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d5462acd543c..b625d6cda928 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18167,6 +18167,14 @@
     githubId = 20342389;
     name = "paneku";
   };
+  panchoh = {
+    name = "pancho horrillo";
+    email = "pancho@pancho.name";
+    matrix = "@panchoh:matrix.org";
+    github = "panchoh";
+    githubId = 471059;
+    keys = [ { fingerprint = "4430 F502 8B19 FAF4 A40E  C4E8 11E0 447D 4ABB A7D0"; } ];
+  };
   panda2134 = {
     email = "me+nixpkgs@panda2134.site";
     github = "panda2134";
