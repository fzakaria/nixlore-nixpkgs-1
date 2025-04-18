From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] markdown-code-runner: 0-unstable-2025-04-13 -> 0-unstable-2025-04-18
Date: Fri, 18 Apr 2025 15:22:37 +0000
Message-ID: <399770.patch.302d6ee2710f@nixpkgs.nixlore.dev>
In-Reply-To: <399770@nixpkgs.nixlore.dev>
References: <399770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399770/commits/302d6ee2710fe04d0a47d1c6e43359f174ae4dab
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/markdown-code-runner/package.nix        | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ma/markdown-code-runner/package.nix b/pkgs/by-name/ma/markdown-code-runner/package.nix
index 8bae1623ec9b..94615392a96c 100644
--- a/pkgs/by-name/ma/markdown-code-runner/package.nix
+++ b/pkgs/by-name/ma/markdown-code-runner/package.nix
@@ -6,26 +6,18 @@
 
 rustPlatform.buildRustPackage {
   pname = "markdown-code-runner";
-  version = "0-unstable-2025-04-13";
+  version = "0-unstable-2025-04-18";
 
   src = fetchFromGitHub {
     owner = "drupol";
     repo = "markdown-code-runner";
-    rev = "b39cdf8990e1a25adc958f58e87a12544724ca9d";
-    hash = "sha256-JvsxS+qRrYzWzPlrCAccaPYPROGULCh1Gs5RAlL7dBo=";
+    rev = "9907df63574d714abcd78f9dfdf4bdda73ff30d6";
+    hash = "sha256-Bn+IsZzV07bm5TNRX3+OOuxi3kj7d73gYPzcdIxWMi8=";
   };
 
-  cargoHash = "sha256-JVbBigWKramdtQR9VPRY777vODOw7Fkz+kyNPSnSCJg=";
-  dontUseCargoParallelTests = true;
+  cargoHash = "sha256-HOJCnuzd6i4v1SpR4jstlpNkvSgH/4kvvE6Lsr4cgbI=";
 
-  checkFlags = [
-    # Flaky tests
-    "--skip=test_check_mode_detects_differences"
-    "--skip=test_check_mode_no_changes_returns_zero"
-    "--skip=test_dry_run_allows_command_failure"
-    "--skip=test_dry_run_does_not_fail_on_error"
-    "--skip=test_dry_run_outputs_warning_but_does_not_write"
-  ];
+  dontUseCargoParallelTests = true;
 
   meta = {
     description = "A configurable Markdown code runner that executes and optionally replaces code blocks using external commands";
