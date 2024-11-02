From: "TheMaxMur" <muravjev.mak@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] vscode-extensions.visualstudioexptteam.intellicode-api-usage-examples: 0.2.8 -> 0.2.9
Date: Sat, 02 Nov 2024 01:15:58 +0000
Message-ID: <353036.patch.e79b047756cd@nixpkgs.nixlore.dev>
In-Reply-To: <353036@nixpkgs.nixlore.dev>
References: <353036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353036/commits/e79b047756cd2790a73bccdcbbad245578768588
X-GitHub-Login: TheMaxMur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index c3cb75af8919..de2e115da2d2 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -5036,8 +5036,8 @@ let
         mktplcRef = {
           name = "intellicode-api-usage-examples";
           publisher = "VisualStudioExptTeam";
-          version = "0.2.8";
-          hash = "sha256-aXAS3QX+mrX0kJqf1LUsvguqRxxC0o+jj1bKQteXPNA=";
+          version = "0.2.9";
+          hash = "sha256-8xBD+WLBaxYt8v3+8lvV2SiqV89iE4jeQod2kH7LNHU=";
         };
         meta = {
           description = "See relevant code examples from GitHub for over 100K different APIs right in your editor";
