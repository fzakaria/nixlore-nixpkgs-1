From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/73] vscode-extensions.scalameta.metals: 1.47.7 -> 1.48.0
Date: Thu, 27 Mar 2025 02:05:35 +0000
Message-ID: <393587.patch.5f695e00aea9@nixpkgs.nixlore.dev>
In-Reply-To: <393587@nixpkgs.nixlore.dev>
References: <393587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393587/commits/5f695e00aea9464eb050debbfe191f070ff4a600
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 070ee635eeeb..e17b516cd91b 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4329,8 +4329,8 @@ let
         mktplcRef = {
           name = "metals";
           publisher = "scalameta";
-          version = "1.47.7";
-          hash = "sha256-K1Er+0phNlWJhoQ1RtWt0/i2GzXcCdSFCy/JcgEukrQ=";
+          version = "1.48.0";
+          hash = "sha256-GtlVj/XvnlsLQb8PwXl6S2OW0mOl8SCR3N76zhZBwxA=";
         };
         meta = {
           license = lib.licenses.asl20;
