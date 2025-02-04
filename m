From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.linear-operator: 0.5.3 -> 0.6
Date: Tue, 04 Feb 2025 10:26:12 +0000
Message-ID: <379311.patch.11e7062ca8f8@nixpkgs.nixlore.dev>
In-Reply-To: <379311@nixpkgs.nixlore.dev>
References: <379311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379311/commits/11e7062ca8f82800ac376632e62b63941fc63ce6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/linear-operator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/linear-operator/default.nix b/pkgs/development/python-modules/linear-operator/default.nix
index ffeb1d8f25de..a328227ae396 100644
--- a/pkgs/development/python-modules/linear-operator/default.nix
+++ b/pkgs/development/python-modules/linear-operator/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "linear-operator";
-  version = "0.5.3";
+  version = "0.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cornellius-gp";
     repo = "linear_operator";
     tag = "v${version}";
-    hash = "sha256-fKDVaHyaneV6MafJd/RT2InZO5cuYoC36YgzQhfIH8g=";
+    hash = "sha256-qBC7wrpcZ8ViFqIOSd2F8heeBRQxrac/l33srHhNaIM=";
   };
 
   build-system = [
