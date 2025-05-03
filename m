From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydmd: 2025.04.01 -> 2025.05.01
Date: Sat, 03 May 2025 18:21:35 +0000
Message-ID: <403977.patch.4cb9600214ee@nixpkgs.nixlore.dev>
In-Reply-To: <403977@nixpkgs.nixlore.dev>
References: <403977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403977/commits/4cb9600214eef703464fe117a1c58b3a9a4f8117
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydmd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pydmd/default.nix b/pkgs/development/python-modules/pydmd/default.nix
index 1e390e8cf6c9..5e6497df2805 100644
--- a/pkgs/development/python-modules/pydmd/default.nix
+++ b/pkgs/development/python-modules/pydmd/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "pydmd";
-  version = "2025.04.01";
+  version = "2025.05.01";
   pyproject = true;
 
   src = fetchFromGitHub {
