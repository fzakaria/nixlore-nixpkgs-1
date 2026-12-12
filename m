From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages.signal: 1.4.8 -> 1.4.9
Date: Sat, 12 Dec 2026 11:41:53 +0000
Message-ID: <601272.patch.dbaecba53183@nixpkgs.nixlore.dev>
In-Reply-To: <601272@nixpkgs.nixlore.dev>
References: <601272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601272/commits/dbaecba53183de3f8bdcbb661529538062e523ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/signal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/signal/default.nix b/pkgs/development/octave-modules/signal/default.nix
index 48cbcff79d06..555df3ae15e8 100644
--- a/pkgs/development/octave-modules/signal/default.nix
+++ b/pkgs/development/octave-modules/signal/default.nix
@@ -11,13 +11,13 @@
 
 buildOctavePackage rec {
   pname = "signal";
-  version = "1.4.8";
+  version = "1.4.9";
 
   src = fetchFromGitHub {
     owner = "gnu-octave";
     repo = "octave-signal";
     tag = version;
-    hash = "sha256-0Nq/3TDsJ9b14so99z8Y9864JZThfORn4Bc8rtfMnBk=";
+    hash = "sha256-oBLxpBKX6S71GuyFuFhLJnOi7EFyGwyYot3acl9CAdU=";
   };
 
   requiredOctavePackages = [
