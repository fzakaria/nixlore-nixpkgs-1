From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.marus25.cortex-debug: 1.6.10 -> 1.12.1
Date: Fri, 14 Feb 2025 12:40:08 +0000
Message-ID: <382029.patch.0521237635b8@nixpkgs.nixlore.dev>
In-Reply-To: <382029@nixpkgs.nixlore.dev>
References: <382029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382029/commits/0521237635b870be3e11704287180ecdb61b4cc9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/marus25.cortex-debug/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/marus25.cortex-debug/default.nix b/pkgs/applications/editors/vscode/extensions/marus25.cortex-debug/default.nix
index e0fcee449198..19fa9e22929e 100644
--- a/pkgs/applications/editors/vscode/extensions/marus25.cortex-debug/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/marus25.cortex-debug/default.nix
@@ -4,8 +4,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "cortex-debug";
     publisher = "marus25";
-    version = "1.6.10";
-    hash = "sha256-6b3JDkX6Xd91VE1h7gYyeukxLsBkn/nNzDQgBm0axRA=";
+    version = "1.12.1";
+    hash = "sha256-ioK6gwtkaAcfxn11lqpwhrpILSfft/byeEqoEtJIfM0=";
   };
   meta = {
     changelog = "https://marketplace.visualstudio.com/items/marus25.cortex-debug/changelog";
