From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/44] vscode-extensions.castwide.solargraph: 0.24.1 -> 0.25.0
Date: Tue, 08 Apr 2025 02:45:33 +0000
Message-ID: <396986.patch.f1614e5c9272@nixpkgs.nixlore.dev>
In-Reply-To: <396986@nixpkgs.nixlore.dev>
References: <396986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396986/commits/f1614e5c9272f85f53bc9a5054327bc7d1280a9b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/castwide.solargraph/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/castwide.solargraph/default.nix b/pkgs/applications/editors/vscode/extensions/castwide.solargraph/default.nix
index ad38fb0393ea..0f1084cd9a24 100644
--- a/pkgs/applications/editors/vscode/extensions/castwide.solargraph/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/castwide.solargraph/default.nix
@@ -4,8 +4,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "solargraph";
     publisher = "castwide";
-    version = "0.24.1";
-    hash = "sha256-M96kGuCKo232rIwLovDU+C/rhEgZWT4s/zsR7CUYPnk=";
+    version = "0.25.0";
+    hash = "sha256-5SmCkHGCS8dYfdSm3NRk091jH44m+7kkj+VL84YKM4g=";
   };
   meta = {
     description = "Ruby language server featuring code completion, intellisense, and inline documentation";
