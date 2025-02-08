From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyflyby: 1.9.10 -> 1.9.11
Date: Sat, 08 Feb 2025 19:14:20 +0000
Message-ID: <380431.patch.7bfe1d3a3968@nixpkgs.nixlore.dev>
In-Reply-To: <380431@nixpkgs.nixlore.dev>
References: <380431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380431/commits/7bfe1d3a396811ffa2dd65102fd561b74a9cce14
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyflyby/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pyflyby/package.nix b/pkgs/by-name/py/pyflyby/package.nix
index ee3957c3248a..366ca2316fcb 100644
--- a/pkgs/by-name/py/pyflyby/package.nix
+++ b/pkgs/by-name/py/pyflyby/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 let
-  version = "1.9.10";
+  version = "1.9.11";
 in
 python3.pkgs.buildPythonApplication rec {
   inherit version;
@@ -15,7 +15,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "deshaw";
     repo = "pyflyby";
     tag = version;
-    hash = "sha256-Q0Z429DUB0PpPNGajuMQBi4K6cotAC8hXP1bo69O7y8=";
+    hash = "sha256-BBFLkojG0MeJ8Bj8cc10x/rUITqb4/UbLB+FQIVpYrw=";
   };
 
   build-system = with python3.pkgs; [
