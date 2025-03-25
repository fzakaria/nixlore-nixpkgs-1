From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] robotframework-tidy: fix build
Date: Tue, 25 Mar 2025 23:15:27 +0000
Message-ID: <393237.patch.8ced044325aa@nixpkgs.nixlore.dev>
In-Reply-To: <393237@nixpkgs.nixlore.dev>
References: <393237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393237/commits/8ced044325aa0c2cc237cd0d45d80adfa813479a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/robotframework-tidy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/robotframework-tidy/package.nix b/pkgs/by-name/ro/robotframework-tidy/package.nix
index c129758de6af..19c1d4b75f20 100644
--- a/pkgs/by-name/ro/robotframework-tidy/package.nix
+++ b/pkgs/by-name/ro/robotframework-tidy/package.nix
@@ -18,7 +18,7 @@ python3.pkgs.buildPythonApplication rec {
 
   build-system = with python3.pkgs; [ setuptools ];
 
-  pythonRelaxDeps = [ "rich-click" ];
+  pythonRelaxDeps = [ "rich_click" ];
 
   dependencies = with python3.pkgs; [
     robotframework
