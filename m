From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] fixup! lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Thu, 28 Nov 2024 21:56:14 +0000
Message-ID: <359984.patch.6b9379f4eb54@nixpkgs.nixlore.dev>
In-Reply-To: <359984@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984/commits/6b9379f4eb54db982611ff2d41dba3338cd1c336
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json                   | 6 +++---
 nixos/doc/manual/release-notes/rl-2505.section.md | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index fb27dde0ffec..ef1c4ff3599b 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -149,9 +149,6 @@
   "sec-changing-config": [
     "index.html#sec-changing-config"
   ],
-  "sec-release-25.05-lib-notable-changes": [
-    "release-notes.html#sec-release-25.05-lib-notable-changes"
-  ],
   "sec-upgrading": [
     "index.html#sec-upgrading"
   ],
@@ -1895,6 +1892,9 @@
   "sec-release-25.05-lib-breaking": [
     "release-notes.html#sec-release-25.05-lib-breaking"
   ],
+  "sec-release-25.05-lib-additions-improvements": [
+    "release-notes.html#sec-release-25.05-lib-additions-improvements"
+  ],
   "sec-release-24.11": [
     "release-notes.html#sec-release-24.11"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 099015c27b7f..4dec1f2bdf79 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -315,6 +315,6 @@
   [`lib.packagesFromDirectoryRecursive`]: https://nixos.org/manual/nixpkgs/stable/#function-library-lib.filesystem.packagesFromDirectoryRecursive
   [`lib.recurseIntoAttrs`]: https://nixos.org/manual/nixpkgs/stable/#function-library-lib.attrsets.recurseIntoAttrs
 
-### Other notable changes {#sec-release-25.05-lib-notable-changes}
+### Additions and Improvements {#sec-release-25.05-lib-additions-improvements}
 
 - [`lib.packagesFromDirectoryRecursive`] can now construct nested scopes matching the directory tree passed as input.
