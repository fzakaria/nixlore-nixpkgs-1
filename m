From: "Nicolas Lenz" <nicolas@eisfunke.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.bierner.emojisense: 0.9.1 -> 0.10.0
Date: Wed, 25 Oct 2023 23:56:11 +0000
Message-ID: <263473.patch.4f3a1da0bb16@nixpkgs.nixlore.dev>
In-Reply-To: <263473@nixpkgs.nixlore.dev>
References: <263473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263473/commits/4f3a1da0bb16af9fa78da2ba40363871e248015d
X-GitHub-Login: Eisfunke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index f162864e9135..bad5a453a555 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -532,8 +532,8 @@ let
         mktplcRef = {
           name = "emojisense";
           publisher = "bierner";
-          version = "0.9.1";
-          sha256 = "sha256-bfhImi2qMHWkgKqkoStS0NtbXTfj6GpcLkI0PSMjuvg=";
+          version = "0.10.0";
+          sha256 = "sha256-PD8edYuJu6QHPYIM08kV85LuKh0H0/MIgFmMxSJFK5M=";
         };
         meta = {
           license = lib.licenses.mit;
