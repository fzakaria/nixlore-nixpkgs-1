From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.mcp: Replace dotlambda with josh as maintainer
Date: Tue, 08 Apr 2025 20:01:40 +0000
Message-ID: <397202.patch.a85de5482632@nixpkgs.nixlore.dev>
In-Reply-To: <397202@nixpkgs.nixlore.dev>
References: <397202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397202/commits/a85de54826322dade2a1ead886900a5b0a3c939d
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mcp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mcp/default.nix b/pkgs/development/python-modules/mcp/default.nix
index 55780ebe8ab9..d303e82b3ee6 100644
--- a/pkgs/development/python-modules/mcp/default.nix
+++ b/pkgs/development/python-modules/mcp/default.nix
@@ -93,6 +93,6 @@ buildPythonPackage rec {
     description = "Official Python SDK for Model Context Protocol servers and clients";
     homepage = "https://github.com/modelcontextprotocol/python-sdk";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dotlambda ];
+    maintainers = with lib.maintainers; [ josh ];
   };
 }
