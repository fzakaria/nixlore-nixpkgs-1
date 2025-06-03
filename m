From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meraki-cli: 1.5.0 -> 1.5.1
Date: Tue, 03 Jun 2025 16:11:51 +0000
Message-ID: <413641.patch.6c5f4da69557@nixpkgs.nixlore.dev>
In-Reply-To: <413641@nixpkgs.nixlore.dev>
References: <413641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413641/commits/6c5f4da695571131d41cc6fc7e89d08f6ca186f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/meraki-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/meraki-cli/default.nix b/pkgs/tools/admin/meraki-cli/default.nix
index d164234b8eed..afe8b5fc161a 100644
--- a/pkgs/tools/admin/meraki-cli/default.nix
+++ b/pkgs/tools/admin/meraki-cli/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonApplication rec {
   pname = "meraki-cli";
-  version = "1.5.0";
+  version = "1.5.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "meraki_cli";
     inherit version;
-    hash = "sha256-YOyeovqRqt6ZMXgLnIxRvPkcW259K8NIBGdb3PwjkMg=";
+    hash = "sha256-FHcKgppclc0L6yuCkpVYfr+jq8hNkt7Hq/44mpHMR20=";
   };
 
   disabledTests = [
