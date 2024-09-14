From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Format: pkgs.writers
Date: Sat, 14 Sep 2024 16:53:03 +0000
Message-ID: <341880.patch.e78c3b6d6e96@nixpkgs.nixlore.dev>
In-Reply-To: <341880@nixpkgs.nixlore.dev>
References: <341880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341880/commits/e78c3b6d6e961a12bfb717ecc9ee73b186a82177
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/writers/scripts.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index df61e9145355..81a88391f324 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -438,7 +438,6 @@ rec {
     ''
     ```
     :::
-
   */
   writeDashBin = name: writeDash "/bin/${name}";
 
@@ -472,7 +471,6 @@ rec {
     ''
     ```
     :::
-
   */
   writeFish =
     name: argsOrScript:
@@ -521,7 +519,6 @@ rec {
     ''
     ```
     :::
-
   */
   writeFishBin = name: writeFish "/bin/${name}";
 
@@ -718,7 +715,6 @@ rec {
     writeLua takes a name an attributeset with libraries and some lua source code and
     returns an executable (should also work with luajit)
 
-
     # Examples
     :::{.example}
     ## `pkgs.writers.writeLua` usage example
@@ -773,7 +769,6 @@ rec {
     writeJS takes a name an attributeset with libraries and some JavaScript sourcecode and
     returns an executable
 
-
     # Inputs
 
     `name`
@@ -788,7 +783,6 @@ rec {
 
     : 3\. Function argument
 
-
     # Examples
     :::{.example}
     ## `pkgs.writers.writeJS` usage example
@@ -853,7 +847,6 @@ rec {
     writePerl takes a name an attributeset with libraries and some perl sourcecode and
     returns an executable
 
-
     # Examples
     :::{.example}
     ## `pkgs.writers.writePerl` usage example
@@ -890,7 +883,6 @@ rec {
     which validates the script with flake8 at build time. If any libraries are specified,
     python.withPackages is used as interpreter, otherwise the "bare" python is used.
 
-
     # Inputs
 
     `python`
@@ -950,7 +942,6 @@ rec {
     writePyPy2 takes a name an attributeset with libraries and some pypy2 sourcecode and
     returns an executable
 
-
     # Examples
     :::{.example}
     ## `pkgs.writers.writePyPy2` usage example
@@ -979,7 +970,6 @@ rec {
     writePython3 takes a name an attributeset with libraries and some python3 sourcecode and
     returns an executable
 
-
     # Examples
     :::{.example}
     ## `pkgs.writers.writePython3` usage example
@@ -1006,7 +996,6 @@ rec {
     writePyPy3 takes a name an attributeset with libraries and some pypy3 sourcecode and
     returns an executable
 
-
     # Examples
     :::{.example}
     ## `pkgs.writers.writePyPy3` usage example
