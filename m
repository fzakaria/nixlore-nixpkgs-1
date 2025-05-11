From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/50] vscode-extensions.devsense.profiler-php-vscode: 1.57.17158 -> 1.58.17223
Date: Sun, 11 May 2025 22:52:51 +0000
Message-ID: <406290.patch.8ebb464deab6@nixpkgs.nixlore.dev>
In-Reply-To: <406290@nixpkgs.nixlore.dev>
References: <406290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406290/commits/8ebb464deab6be1485e0ffd40975ff7d18f22203
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 7359924178fd..f168e0959c0e 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1429,8 +1429,8 @@ let
         mktplcRef = {
           name = "profiler-php-vscode";
           publisher = "devsense";
-          version = "1.57.17158";
-          hash = "sha256-Ng7zuyNQjrQwqjgMl2NC204uPFD6lkbYp+zN+y9NC/A=";
+          version = "1.58.17223";
+          hash = "sha256-LC/I/r7ZPOZJ21eGPKLOZEtiKXeIIggAaE8fSKHnTjg=";
         };
         meta = {
           changelog = "https://marketplace.visualstudio.com/items/DEVSENSE.profiler-php-vscode/changelog";
