From: "NPN" <102634596+PNP-MA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] Update pkgs/by-name/su/sublist3r/package.nix
Date: Sun, 03 Nov 2024 13:42:31 +0000
Message-ID: <353380.patch.651bb3d85400@nixpkgs.nixlore.dev>
In-Reply-To: <353380@nixpkgs.nixlore.dev>
References: <353380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353380/commits/651bb3d854003529d62376e45095712f5ce88cf6
X-GitHub-Login: PNP-MA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/by-name/su/sublist3r/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/sublist3r/package.nix b/pkgs/by-name/su/sublist3r/package.nix
index 7a486fbd496d..a4c067a359f5 100644
--- a/pkgs/by-name/su/sublist3r/package.nix
+++ b/pkgs/by-name/su/sublist3r/package.nix
@@ -22,7 +22,7 @@ python3Packages.buildPythonApplication rec {
     # If Sublist3r includes any additional files to install, you can handle them here.
   '';
 
-  # Disable tests if necessary; otherwise, configure `checkPhase` for running tests.
+  # Project has no tests
   doCheck = false;
 
   meta = with lib; {
