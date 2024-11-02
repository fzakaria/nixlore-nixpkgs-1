From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/40] azure-cli.extensions-tool: fix typo in commit message
Date: Sat, 02 Nov 2024 11:36:15 +0000
Message-ID: <353094.patch.69c04ee31869@nixpkgs.nixlore.dev>
In-Reply-To: <353094@nixpkgs.nixlore.dev>
References: <353094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353094/commits/69c04ee31869b54e1b76defc7847e5e8f4c7e074
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/az/azure-cli/extensions-tool.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-tool.py b/pkgs/by-name/az/azure-cli/extensions-tool.py
index 7a6a6913e2a9..74e58723a099 100644
--- a/pkgs/by-name/az/azure-cli/extensions-tool.py
+++ b/pkgs/by-name/az/azure-cli/extensions-tool.py
@@ -304,7 +304,7 @@ def main() -> None:
         extensions_local.remove(prev)
         extensions_local.add(new)
         commit_msg = (
-            f"azure-cli-extension.{prev.pname}: {prev.version} -> {new.version}"
+            f"azure-cli-extensions.{prev.pname}: {prev.version} -> {new.version}"
         )
         _write_extension_set(extension_file, extensions_local)
         if args.commit:
