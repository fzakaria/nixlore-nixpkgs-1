From: "Daniel Sidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Tue, 19 Mar 2024 21:46:52 +0000
Message-ID: <297270.patch.79c438e65a6f@nixpkgs.nixlore.dev>
In-Reply-To: <297270@nixpkgs.nixlore.dev>
References: <297270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297270/commits/79c438e65a6f34b9f896b5b192c4fc0b6e4455e2
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/trivial.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index 1a1e166f980e..936ad207c03d 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -76,6 +76,16 @@ in {
   /**
     Pipes a value through a list of functions, left to right.
 
+    # Inputs
+
+    `value`
+
+    : Value to start piping.
+
+    `fns`
+
+    : List of functions to apply sequentially.
+
     # Type
 
     ```
@@ -653,6 +663,16 @@ in {
     To get a call stack trace and abort evaluation, set the environment variable
     `NIX_ABORT_ON_WARN=true` and set the Nix options `--option pure-eval false --show-trace`
 
+    # Inputs
+
+    `msg`
+
+    : Warning message to print.
+
+    `val`
+
+    : Value to return as-is.
+
     # Type
 
     ```
@@ -678,6 +698,10 @@ in {
 
     : 2\. Function argument
 
+    `val`
+
+    : Value to return as-is.
+
     # Type
 
     ```
@@ -700,6 +724,10 @@ in {
 
     : 2\. Function argument
 
+    `val`
+
+    : Value to return as-is.
+
     # Type
 
     ```
