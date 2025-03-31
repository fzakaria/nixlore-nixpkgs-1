From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-aggregator: 4.0.2 -> 4.1
Date: Mon, 31 Mar 2025 08:46:18 +0000
Message-ID: <394845.patch.859e0c965572@nixpkgs.nixlore.dev>
In-Reply-To: <394845@nixpkgs.nixlore.dev>
References: <394845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394845/commits/859e0c965572c191648eb95d8f9c35239f8b1828
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-aggregator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-aggregator/package.nix b/pkgs/by-name/gi/git-aggregator/package.nix
index bb0fcabe04da..39cbf1e3cc01 100644
--- a/pkgs/by-name/gi/git-aggregator/package.nix
+++ b/pkgs/by-name/gi/git-aggregator/package.nix
@@ -7,13 +7,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "git-aggregator";
-  version = "4.0.2";
+  version = "4.1";
 
   src = fetchFromGitHub {
     owner = "acsone";
     repo = "git-aggregator";
     tag = version;
-    hash = "sha256-6o+bf3s5KyRQWA7hp3xk76AfxBdzP0lOBOozgwe3Wtw=";
+    hash = "sha256-sZYh3CN15WTCQ59W24ERJdP48EJt571cbkswLQ3JL2g=";
   };
 
   nativeBuildInputs = with python3Packages; [
