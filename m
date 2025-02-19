From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linode-cli: 5.54.0 -> 5.56.2
Date: Wed, 19 Feb 2025 17:43:11 +0000
Message-ID: <383443.patch.d8dc29ec9141@nixpkgs.nixlore.dev>
In-Reply-To: <383443@nixpkgs.nixlore.dev>
References: <383443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383443/commits/d8dc29ec91415052648ff0f7536d632f93042818
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/linode-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/virtualization/linode-cli/default.nix b/pkgs/tools/virtualization/linode-cli/default.nix
index 8a8353ec1dc5..a174e47c63ed 100644
--- a/pkgs/tools/virtualization/linode-cli/default.nix
+++ b/pkgs/tools/virtualization/linode-cli/default.nix
@@ -16,7 +16,7 @@
 }:
 
 let
-  hash = "sha256-ITsZUjk0O7SvXOsj/sUD99pJPOZvOcLV1I6avV6Jeds=";
+  hash = "sha256-QQxadKVEIh1PvD8FdYgJ/U1iyWdy6FvO+LUELQ70KKw=";
   # specVersion taken from: https://www.linode.com/docs/api/openapi.yaml at `info.version`.
   specVersion = "4.176.0";
   specHash = "sha256-P1E8Ga5ckrsw/CX0kxFef5fe8/p/pDCLuleX9wR5l48=";
@@ -29,7 +29,7 @@ in
 
 buildPythonApplication rec {
   pname = "linode-cli";
-  version = "5.54.0";
+  version = "5.56.2";
   pyproject = true;
 
   src = fetchPypi {
