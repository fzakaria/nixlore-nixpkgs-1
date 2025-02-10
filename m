From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cwcwidth: 0.1.9 -> 0.1.10
Date: Mon, 10 Feb 2025 21:02:35 +0000
Message-ID: <380996.patch.28b1005a573f@nixpkgs.nixlore.dev>
In-Reply-To: <380996@nixpkgs.nixlore.dev>
References: <380996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380996/commits/28b1005a573f67a9dd7c0f9b853acbbbe444f6a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cwcwidth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cwcwidth/default.nix b/pkgs/development/python-modules/cwcwidth/default.nix
index 75b8b091c39b..757cfba7874c 100644
--- a/pkgs/development/python-modules/cwcwidth/default.nix
+++ b/pkgs/development/python-modules/cwcwidth/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "cwcwidth";
-  version = "0.1.9";
+  version = "0.1.10";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-8Z0RoBSNSoys0GTJbpO8qM40FaGGroIEA49F4Qjbdrg=";
+    hash = "sha256-dGh2D3LB9BB74bKyhUvAAEAeo2pp2u02+5ZqHhmnoSQ=";
   };
 
   nativeBuildInputs = [
