From: "Faye Duxovni" <duxovni@duxovni.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix href in services.syncthing.overrideFolders default text
Date: Sun, 23 Jun 2024 01:20:22 +0000
Message-ID: <321872.patch.12a4ec909222@nixpkgs.nixlore.dev>
In-Reply-To: <321872@nixpkgs.nixlore.dev>
References: <321872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321872/commits/12a4ec909222e9366863d2dd28baae8b811262d3
X-GitHub-Login: duxovni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/syncthing.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index 81fad3cf2e99..561fe7ef08ea 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -185,7 +185,7 @@ in {
         default = !anyAutoAccept;
         defaultText = literalMD ''
           `true` unless any device has the
-          [autoAcceptFolders](#opt-services.syncthing.settings.devices.<name>.autoAcceptFolders)
+          [autoAcceptFolders](#opt-services.syncthing.settings.devices._name_.autoAcceptFolders)
           option set to `true`.
         '';
         description = ''
