From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/50] vscode-extensions.nimlang.nimlang: 1.8.0 -> 1.8.1
Date: Sun, 11 May 2025 22:53:10 +0000
Message-ID: <406290.patch.883199cb3994@nixpkgs.nixlore.dev>
In-Reply-To: <406290@nixpkgs.nixlore.dev>
References: <406290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406290/commits/883199cb3994d9fc767bf87230d78184d14bc271
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/nimlang.nimlang/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/nimlang.nimlang/default.nix b/pkgs/applications/editors/vscode/extensions/nimlang.nimlang/default.nix
index 047ad2b6d036..0c79e83de0d7 100644
--- a/pkgs/applications/editors/vscode/extensions/nimlang.nimlang/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/nimlang.nimlang/default.nix
@@ -4,8 +4,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "nimlang";
     publisher = "nimlang";
-    version = "1.8.0";
-    hash = "sha256-5GwCKDG8DJnen0zDJYeFuqhyitPyORRPsB+DvbzAivw=";
+    version = "1.8.1";
+    hash = "sha256-Apfq0VeLEmXnxsaipA+aJr/QX+chAQQGQQ+64hqFIbA=";
   };
   meta = {
     description = "Nim language support for VS Code";
