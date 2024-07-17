From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/wayfire: enable xdg.icons
Date: Wed, 17 Jul 2024 13:20:29 +0000
Message-ID: <327913.patch.100d5e4c17e5@nixpkgs.nixlore.dev>
In-Reply-To: <327913@nixpkgs.nixlore.dev>
References: <327913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327913/commits/100d5e4c17e51fcb0125dd902e4557698bd57df5
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/wayfire.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/wayland/wayfire.nix b/nixos/modules/programs/wayland/wayfire.nix
index 1c3950bff47d..381d14fb8e21 100644
--- a/nixos/modules/programs/wayland/wayfire.nix
+++ b/nixos/modules/programs/wayland/wayfire.nix
@@ -52,6 +52,8 @@ in
 
           services.displayManager.sessionPackages = [ finalPackage ];
 
+          xdg.icons.enable = true;
+
           xdg.portal = {
             enable = lib.mkDefault true;
             wlr.enable = lib.mkDefault true;
