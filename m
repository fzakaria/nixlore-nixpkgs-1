From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/73] vscode-extensions.dendron.dendron-paste-image: 1.1.1 -> 1.1.3
Date: Thu, 27 Mar 2025 02:04:52 +0000
Message-ID: <393587.patch.ebe222397624@nixpkgs.nixlore.dev>
In-Reply-To: <393587@nixpkgs.nixlore.dev>
References: <393587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393587/commits/ebe2223976244e74e5f6162ad03c3a2f78503681
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/dendron.dendron-paste-image/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/dendron.dendron-paste-image/default.nix b/pkgs/applications/editors/vscode/extensions/dendron.dendron-paste-image/default.nix
index 74cd1f7df510..600f2ad7ad9a 100644
--- a/pkgs/applications/editors/vscode/extensions/dendron.dendron-paste-image/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/dendron.dendron-paste-image/default.nix
@@ -4,8 +4,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "dendron-paste-image";
     publisher = "dendron";
-    version = "1.1.1";
-    hash = "sha256-SlW8MEWBgf8cJsdSzeegqPiAlEvlnrxuvrJJdhHwq2E=";
+    version = "1.1.3";
+    hash = "sha256-nnaHXQAOEblQRKqbDIsuTVrdh3BlDnWJGy9ai2bv02c=";
   };
   meta = {
     description = "Paste images directly from your clipboard to markdown/asciidoc(or other file)!";
