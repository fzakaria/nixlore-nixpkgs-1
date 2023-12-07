From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_vscode-extensions.ms-toolsai.jupyter:_2023.2.100041?= =?utf-8?q?1022_=E2=86=92_2023.11.1003402403?=
Date: Thu, 07 Dec 2023 02:12:29 +0000
Message-ID: <272587.patch.b534aaabeb26@nixpkgs.nixlore.dev>
In-Reply-To: <272587@nixpkgs.nixlore.dev>
References: <272587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272587/commits/b534aaabeb265a51f335ed49404aa6c33110fd0e
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/ms-toolsai.jupyter/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-toolsai.jupyter/default.nix b/pkgs/applications/editors/vscode/extensions/ms-toolsai.jupyter/default.nix
index 9d157bb7b2e0..8f9777624169 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-toolsai.jupyter/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-toolsai.jupyter/default.nix
@@ -4,8 +4,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "jupyter";
     publisher = "ms-toolsai";
-    version = "2023.2.1000411022";
-    sha256 = "sha256-gMK/t/rLXYN3rlHxxVeW0W/FWEP0ZCiEwzM8DY14vYg=";
+    version = "2023.11.1003402403";
+    sha256 = "sha256-CQoWy51ZncgWXLiecGDKFHMYZtiTbS2QBzTFyQFPcTg=";
   };
 
   nativeBuildInputs = [
