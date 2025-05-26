From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bees: fix option example
Date: Mon, 26 May 2025 03:11:01 +0000
Message-ID: <410992.patch.48b018d02a3a@nixpkgs.nixlore.dev>
In-Reply-To: <410992@nixpkgs.nixlore.dev>
References: <410992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410992/commits/48b018d02a3a608510155544e72549819144b092
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The attribute name usually corresponds to the path of the filesystem.

(cherry picked from commit 2e68a674bd80c8ac26013552dbb7abd2bab052c6)
---
 nixos/modules/services/misc/bees.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/bees.nix b/nixos/modules/services/misc/bees.nix
index 2815bb035cb7..96c4789f86e0 100644
--- a/nixos/modules/services/misc/bees.nix
+++ b/nixos/modules/services/misc/bees.nix
@@ -87,7 +87,7 @@ in
       default = { };
       example = lib.literalExpression ''
         {
-          root = {
+          "-" = {
             spec = "LABEL=root";
             hashTableSizeMB = 2048;
             verbosity = "crit";
