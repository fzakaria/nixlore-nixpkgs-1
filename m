From: "TheMaxMur" <muravjev.mak@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.naumovs.theme-oceanicnext: remove platforms
Date: Mon, 11 Mar 2024 09:14:02 +0000
Message-ID: <294930.patch.8f6198af4188@nixpkgs.nixlore.dev>
In-Reply-To: <294930@nixpkgs.nixlore.dev>
References: <294930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294930/commits/8f6198af4188ff91bac6e2827239a15677e5ade6
X-GitHub-Login: TheMaxMur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 7cee28c2a569..4d6f408b7c9f 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2984,7 +2984,6 @@ let
           homepage = "https://github.com/voronianski/oceanic-next-color-scheme";
           license = lib.licenses.unlicense;
           maintainers = [ lib.maintainers.themaxmur ];
-          platforms = [ "x86_64-linux" "aarch64-darwin" ];
         };
       };
 
