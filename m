From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.weaviate-client: disabled failed test
Date: Wed, 25 Dec 2024 13:35:23 +0000
Message-ID: <368121.patch.46717f4547bb@nixpkgs.nixlore.dev>
In-Reply-To: <368121@nixpkgs.nixlore.dev>
References: <368121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368121/commits/46717f4547bb1e9411dda473d152a2d2d5461a39
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/weaviate-client/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/weaviate-client/default.nix b/pkgs/development/python-modules/weaviate-client/default.nix
index a8b18ad3bf55..9aaf080a7863 100644
--- a/pkgs/development/python-modules/weaviate-client/default.nix
+++ b/pkgs/development/python-modules/weaviate-client/default.nix
@@ -81,6 +81,7 @@ buildPythonPackage rec {
   disabledTests = [
     # Need network
     "test_bearer_token"
+    "test_auth_header_with_catchall_proxy"
     "test_token_refresh_timeout"
     "test_with_simple_auth_no_oidc_via_api_key"
     "test_client_with_extra_options"
