From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] olm: add more information to `knownVulnerabilities`
Date: Fri, 16 Aug 2024 19:16:01 +0000
Message-ID: <335189.patch.c59e18b238b8@nixpkgs.nixlore.dev>
In-Reply-To: <335189@nixpkgs.nixlore.dev>
References: <335189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335189/commits/c59e18b238b8890e48d11c5c426e277cb568c284
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE numbers were assigned, and This Week in Matrix included an
announcement from the Matrix.org project lead. An official post from
the Matrix.org Foundation is apparently still pending.

(cherry picked from commit 069f7de1e790f0e4826609e3d2e0224360af4dfa)
---
 pkgs/development/libraries/olm/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/olm/default.nix b/pkgs/development/libraries/olm/default.nix
index f95574198710..3fda0206ace5 100644
--- a/pkgs/development/libraries/olm/default.nix
+++ b/pkgs/development/libraries/olm/default.nix
@@ -51,6 +51,12 @@ stdenv.mkDerivation rec {
 
       For further information, see:
 
+      * The CVE records for the known vulnerabilities:
+
+        * CVE-2024-45191
+        * CVE-2024-45192
+        * CVE-2024-45193
+
       * The libolm deprecation notice:
         <https://gitlab.matrix.org/matrix-org/olm/-/blob/6d4b5b07887821a95b144091c8497d09d377f985/README.md#important-libolm-is-now-deprecated>
 
@@ -60,8 +66,9 @@ stdenv.mkDerivation rec {
       * The blog post disclosing the details of the known vulnerabilities:
         <https://soatok.blog/2024/08/14/security-issues-in-matrixs-olm-library/>
 
-      * The Matrix.org project lead’s response to the disclosure:
-        <https://news.ycombinator.com/item?id=41249371>
+      * The announcement in This Week in Matrix from the Matrix.org
+        project lead:
+        <https://matrix.org/blog/2024/08/16/this-week-in-matrix-2024-08-16/#dept-of-encryption-closed-lock-with-key>
 
       * A (likely incomplete) aggregation of client tracking issue links:
         <https://github.com/NixOS/nixpkgs/pull/334638#issuecomment-2289025802>
