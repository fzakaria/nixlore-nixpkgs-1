From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] test
Date: Sat, 10 May 2025 15:32:02 +0000
Message-ID: <405921.patch.11debb8e80d1@nixpkgs.nixlore.dev>
In-Reply-To: <405921@nixpkgs.nixlore.dev>
References: <405921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405921/commits/11debb8e80d1bed79adb3abbac1d0c95bfcafaa0
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/release-notes.md | 2 ++
 lib/README.md                      | 2 ++
 shell.nix                          | 1 +
 3 files changed, 5 insertions(+)

diff --git a/doc/release-notes/release-notes.md b/doc/release-notes/release-notes.md
index 454ea7c50a9e..212d52844f3f 100644
--- a/doc/release-notes/release-notes.md
+++ b/doc/release-notes/release-notes.md
@@ -1,5 +1,7 @@
 # Release Notes {#chap-release-notes}
 
+TEST
+
 This section lists the release notes for each stable version of Nixpkgs and current unstable revision.
 
 ```{=include=} sections
diff --git a/lib/README.md b/lib/README.md
index 1cf10670ecb2..9964a451d1be 100644
--- a/lib/README.md
+++ b/lib/README.md
@@ -1,5 +1,7 @@
 # Nixpkgs lib
 
+TEST
+
 This directory contains the implementation, documentation and tests for the Nixpkgs `lib` library.
 
 ## Overview
diff --git a/shell.nix b/shell.nix
index 6de2ff12daac..fdd2f5acebf2 100644
--- a/shell.nix
+++ b/shell.nix
@@ -10,6 +10,7 @@
 # If you'd like to test out changes to the tools themselves, you can pass
 #
 #     nix-shell --arg nixpkgs ./.
+# TEST
 #
 {
   system ? builtins.currentSystem,
