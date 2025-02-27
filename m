From: "Omar Crespo" <crespomerchano@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vimPlugins.avante-nvim: add jackres to maintainers
Date: Thu, 27 Feb 2025 07:41:12 +0000
Message-ID: <385493.patch.5bc674263ac9@nixpkgs.nixlore.dev>
In-Reply-To: <385493@nixpkgs.nixlore.dev>
References: <385493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385493/commits/5bc674263ac93995073ef6dad4489b4fc3aa9ccc
X-GitHub-Login: omarcresp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/avante-nvim/default.nix    | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix
index 15cd25a1926f..cde2055195a6 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix
@@ -87,6 +87,7 @@ vimUtils.buildVimPlugin {
     maintainers = with lib.maintainers; [
       ttrei
       aarnphm
+      jackcres
     ];
   };
 }
