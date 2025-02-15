From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python312Packages.zenoh: opt out of auto update
Date: Sat, 15 Feb 2025 15:11:38 +0000
Message-ID: <382334.patch.269ba5b68a5b@nixpkgs.nixlore.dev>
In-Reply-To: <382334@nixpkgs.nixlore.dev>
References: <382334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382334/commits/269ba5b68a5b16c08e59d83777b54631d03ac3bf
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zenoh/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/zenoh/default.nix b/pkgs/development/python-modules/zenoh/default.nix
index 6566e08e0465..5c3be767115f 100644
--- a/pkgs/development/python-modules/zenoh/default.nix
+++ b/pkgs/development/python-modules/zenoh/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "zenoh";
-  version = "1.2.0";
+  version = "1.2.0"; # nixpkgs-update: no auto update
   pyproject = true;
 
   src = fetchFromGitHub {
