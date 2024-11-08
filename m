From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.notion-client: add comment to why test is disabled
Date: Fri, 08 Nov 2024 09:04:55 +0000
Message-ID: <354431.patch.8f8d0c7219d3@nixpkgs.nixlore.dev>
In-Reply-To: <354431@nixpkgs.nixlore.dev>
References: <354431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354431/commits/8f8d0c7219d37255d0d5fb71897fe2a7369dcef9
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/notion-client/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/notion-client/default.nix b/pkgs/development/python-modules/notion-client/default.nix
index ca931b8510d6..12500e9fe854 100644
--- a/pkgs/development/python-modules/notion-client/default.nix
+++ b/pkgs/development/python-modules/notion-client/default.nix
@@ -44,6 +44,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "notion_client" ];
 
   disabledTests = [
+    # requires network access
     "test_api_http_response_error"
   ];
 
