From: "developomp" <developomp@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.antfu.slidev: 51.2.2 -> 51.3.0
Date: Sun, 02 Mar 2025 01:37:36 +0000
Message-ID: <386274.patch.652d0c02bfe6@nixpkgs.nixlore.dev>
In-Reply-To: <386274@nixpkgs.nixlore.dev>
References: <386274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386274/commits/652d0c02bfe6b4b91e3d9d5325a9c61ede773792
X-GitHub-Login: developomp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 9522e2ac3b01..47882506eb4b 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -286,8 +286,8 @@ let
         mktplcRef = {
           publisher = "antfu";
           name = "slidev";
-          version = "51.2.2";
-          hash = "sha256-wq7xn2kQ7gKAgWaTfdd+5tcqe0tM8JW3gqFIiUsB11k=";
+          version = "51.3.0";
+          hash = "sha256-rRF+vVFCEgIPtCdxVYClQVZVp52DcKXiLLNWzORETTg=";
         };
         meta = {
           license = lib.licenses.mit;
