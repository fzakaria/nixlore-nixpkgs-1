From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pixel-font-knife: drop support for python 3.10-3.11
Date: Tue, 17 Jun 2025 06:29:54 +0000
Message-ID: <417445.patch.58bef8aedf3f@nixpkgs.nixlore.dev>
In-Reply-To: <417445@nixpkgs.nixlore.dev>
References: <417445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417445/commits/58bef8aedf3ff4fc7bd307180ff0fd0a399a824a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pixel-font-knife/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pixel-font-knife/default.nix b/pkgs/development/python-modules/pixel-font-knife/default.nix
index b81cd7884fa0..c5b4bac1528c 100644
--- a/pkgs/development/python-modules/pixel-font-knife/default.nix
+++ b/pkgs/development/python-modules/pixel-font-knife/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   version = "0.0.16";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
+  disabled = pythonOlder "3.12";
 
   src = fetchPypi {
     pname = "pixel_font_knife";
