From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mgitstatus: 2.2 -> 2.3
Date: Thu, 31 Oct 2024 15:34:16 +0000
Message-ID: <352643.patch.11d903c26bce@nixpkgs.nixlore.dev>
In-Reply-To: <352643@nixpkgs.nixlore.dev>
References: <352643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352643/commits/11d903c26bcea133352b093dfcd8ee4bd4e22a1e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mg/mgitstatus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mg/mgitstatus/package.nix b/pkgs/by-name/mg/mgitstatus/package.nix
index 1214123cedd6..e5a1b14c8ede 100644
--- a/pkgs/by-name/mg/mgitstatus/package.nix
+++ b/pkgs/by-name/mg/mgitstatus/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mgitstatus";
-  version = "2.2";
+  version = "2.3";
 
   src = fetchFromGitHub {
     owner = "fboender";
     repo = "multi-git-status";
     rev = finalAttrs.version;
-    hash = "sha256-jzoX7Efq9+1UdXQdhLRqBlhU3cBrk5AZblg9AYetItg=";
+    hash = "sha256-DToyP6TD9up0k2/skMW3el6hNvKD+c8q2zWpk0QZGRA=";
   };
 
   installFlags = [
