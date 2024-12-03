From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.unifi-ap: 0.0.1 -> 0.0.2
Date: Tue, 03 Dec 2024 02:54:13 +0000
Message-ID: <361306.patch.d6d4c8516e0c@nixpkgs.nixlore.dev>
In-Reply-To: <361306@nixpkgs.nixlore.dev>
References: <361306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361306/commits/d6d4c8516e0c9a1e35e3bc44813ed5cc7fb26aaa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/unifi-ap/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/unifi-ap/default.nix b/pkgs/development/python-modules/unifi-ap/default.nix
index f5bfb6088bc0..44f6eda6dba6 100644
--- a/pkgs/development/python-modules/unifi-ap/default.nix
+++ b/pkgs/development/python-modules/unifi-ap/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "unifi-ap";
-  version = "0.0.1";
+  version = "0.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tofuSCHNITZEL";
     repo = "unifi_ap";
-    rev = "v${version}";
-    hash = "sha256-dEaDRcQEx+n+zvxVHD58B1AdFj004L76AtVDesnP+gQ=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-LQqeXFtrOc1h3yJuDrFRt3mqVcDIJb/23rcu/l6YpUQ=";
   };
 
   build-system = [
