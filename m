From: =?utf-8?b?4punLTQ0MDcyOSBbc29waGllXQ==?= <sophie@999eagle.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fedifetcher: 7.1.12 -> 7.1.14
Date: Sat, 07 Dec 2024 11:35:41 +0000
Message-ID: <362778.patch.07044a2911fe@nixpkgs.nixlore.dev>
In-Reply-To: <362778@nixpkgs.nixlore.dev>
References: <362778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362778/commits/07044a2911feb45786d364ccd3a75edc7f2cd909
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 51c4a6cd8b7c18eab0ff5fabd901467b33089634)
---
 pkgs/by-name/fe/fedifetcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/fedifetcher/package.nix b/pkgs/by-name/fe/fedifetcher/package.nix
index 4eac63989761..9ef45d07a39f 100644
--- a/pkgs/by-name/fe/fedifetcher/package.nix
+++ b/pkgs/by-name/fe/fedifetcher/package.nix
@@ -2,14 +2,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "fedifetcher";
-  version = "7.1.12";
+  version = "7.1.14";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "nanos";
     repo = "FediFetcher";
     rev = "refs/tags/v${version}";
-    hash = "sha256-DWex4pZV9ZVR1bqYcOpTe74ZQCQCQQxjWrv0QgtRY40=";
+    hash = "sha256-SfR4CYVs2kLLguKCau+x5vy6ha48Zd43OJ+tsA6M9yg=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
