From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sladeUnstable: 3.2.7-unstable-2025-04-22 -> 3.2.7-unstable-2025-05-09
Date: Fri, 23 May 2025 04:01:17 +0000
Message-ID: <410028.patch.063044745c0c@nixpkgs.nixlore.dev>
In-Reply-To: <410028@nixpkgs.nixlore.dev>
References: <410028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410028/commits/063044745c0c8506b56d864632f96f92e2012834
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/doom-ports/slade/git.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/doom-ports/slade/git.nix b/pkgs/games/doom-ports/slade/git.nix
index 35e3a977ff57..941ec75df7b2 100644
--- a/pkgs/games/doom-ports/slade/git.nix
+++ b/pkgs/games/doom-ports/slade/git.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation {
   pname = "slade";
-  version = "3.2.7-unstable-2025-04-22";
+  version = "3.2.7-unstable-2025-05-09";
 
   src = fetchFromGitHub {
     owner = "sirjuddington";
     repo = "SLADE";
-    rev = "f8584231353845148c7623990dd90291fcb70f33";
-    hash = "sha256-tP84FfSjfOxFh8S7GuyHB0M13Svx6SLbloo8xt9oORU=";
+    rev = "a515292e74f92f6a54f29feb96cc198aa1981f1b";
+    hash = "sha256-4H4L9PXhBmoDl1ZorlMPp7zSSX7G94VIcyjdX7zYauk=";
   };
 
   nativeBuildInputs = [
