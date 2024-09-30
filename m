From: "Felix Leitz" <felix.leitz@active-group.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-workflow: 5.6.0 -> 5.13.0
Date: Mon, 30 Sep 2024 08:19:22 +0000
Message-ID: <345458.patch.56e6f02c87a3@nixpkgs.nixlore.dev>
In-Reply-To: <345458@nixpkgs.nixlore.dev>
References: <345458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345458/commits/56e6f02c87a3efe07babcc3ba141cccbfebf1ad0
X-GitHub-Login: lzszt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update vscode extension gitlab-workflow to latest version 5.13.0.
---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 137454efd694..0e2a0e1bc4fc 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2119,8 +2119,8 @@ let
         mktplcRef = {
           name = "gitlab-workflow";
           publisher = "gitlab";
-          version = "5.6.0";
-          hash = "sha256-K4oCMQBH5jrt61f/C3DDZC61RuDvOApnPEF3AsOrE20=";
+          version = "5.13.0";
+          hash = "sha256-A9QFW6Vk+g0pJfpXmZdUWJ/+WJBFXG79NXpCBuTjjok=";
         };
         meta = {
           description = "GitLab extension for Visual Studio Code";
