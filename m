From: "Giovanni Nicosia (mood)" <mood.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: fix extension compatibility for >=1.99
Date: Tue, 08 Apr 2025 10:13:05 +0000
Message-ID: <397053.patch.4b3005b20b08@nixpkgs.nixlore.dev>
In-Reply-To: <397053@nixpkgs.nixlore.dev>
References: <397053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397053/commits/4b3005b20b0856ecf66b2872073cc0b259f08e42
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 63d1f22bf9b7..76ed5dbe3d38 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2123,8 +2123,8 @@ let
           publisher = "github";
           name = "copilot-chat";
           # Verify which version is available with nix run nixpkgs#vsce -- show github.copilot-chat --json
-          version = "0.26.2025030506"; # latest compatible with vscode ^1.98
-          hash = "sha256-mCmZs5xGxcqHyo8NyMjk2mu9LmxFlMb2NGUwjXg27JA=";
+          version = "0.27.2025040801"; # latest compatible with vscode >=1.99
+          hash = "sha256-NacJA3PkNZE4VyyzYaU7IcsEX3repafz9aQ2mSoay48=";
         };
         meta = {
           description = "GitHub Copilot Chat is a companion extension to GitHub Copilot that houses experimental chat features";
