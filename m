From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc/rl-2511: move Darwin libc++ release note further down
Date: Tue, 10 Jun 2025 12:55:36 +0000
Message-ID: <415566.patch.c18a35bdb2df@nixpkgs.nixlore.dev>
In-Reply-To: <415566@nixpkgs.nixlore.dev>
References: <415566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415566/commits/c18a35bdb2dfeae00701f180e85c704c51eee717
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is less relevant to users than version support.
---
 doc/release-notes/rl-2511.section.md | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index acd5f951ec5a..8d2e36d9035c 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -12,15 +12,15 @@
 - The default GHC version has been updated from 9.8 to 9.10.
   `haskellPackages` correspondingly uses Stackage LTS 24 (instead of LTS 23) as a baseline.
 
-- Darwin has switched to using the system libc++. This was done for improved compatibility and to avoid ODR violations.
-  If a newer C++ library feature is not available on the default deployment target, you will need to increase the deployment target.
-  See the Darwin platform documentation for more details.
-
 - **This release of Nixpkgs requires macOS Sonoma 14.0 or newer, as announced in the 25.05 release notes.**
   The default SDK is now 14.4, but the minimum version is 14.0.
   cc-wrapper will enforce that availability annotations are used or an appropriate deployment target is set.
   See the Darwin platform notes for details.
 
+- Darwin has switched to using the system libc++. This was done for improved compatibility and to avoid ODR violations.
+  If a newer C++ library feature is not available on the default deployment target, you will need to increase the deployment target.
+  See the Darwin platform documentation for more details.
+
 - LLVM has been updated from 19 to 21.
 
 ## Backward Incompatibilities {#sec-nixpkgs-release-25.11-incompatibilities}
