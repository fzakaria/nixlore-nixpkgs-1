From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sigal: 2.4 -> 2.5
Date: Tue, 04 Mar 2025 02:41:07 +0000
Message-ID: <386901.patch.bc4dbacd927c@nixpkgs.nixlore.dev>
In-Reply-To: <386901@nixpkgs.nixlore.dev>
References: <386901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386901/commits/bc4dbacd927c61469dbdea5961a500e455ded6b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sigal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/sigal/package.nix b/pkgs/by-name/si/sigal/package.nix
index 594edec88205..a588678931c9 100644
--- a/pkgs/by-name/si/sigal/package.nix
+++ b/pkgs/by-name/si/sigal/package.nix
@@ -8,12 +8,12 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "sigal";
-  version = "2.4";
+  version = "2.5";
   pyproject = true;
 
   src = fetchPypi {
     inherit version pname;
-    hash = "sha256-pDTaqtqfuk7tACkyaKClTJotuVcTKli5yx1wbEM93TM=";
+    hash = "sha256-IOAQ6lMudYH+Ukx27VKbPNKmQKBaX3j0p750nC5Y1Hg=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
