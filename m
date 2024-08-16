From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/displayManager: mention how to get a list of defaultSession
Date: Fri, 16 Aug 2024 20:37:03 +0000
Message-ID: <335208.patch.1dffd4f4aea2@nixpkgs.nixlore.dev>
In-Reply-To: <335208@nixpkgs.nixlore.dev>
References: <335208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335208/commits/1dffd4f4aea22904d0399b35fcabeaf4c08cd8eb
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/display-managers/default.nix b/nixos/modules/services/display-managers/default.nix
index 894370199e79..81919923ded8 100644
--- a/nixos/modules/services/display-managers/default.nix
+++ b/nixos/modules/services/display-managers/default.nix
@@ -125,6 +125,8 @@ in
           Graphical session to pre-select in the session chooser (only effective for GDM, LightDM and SDDM).
 
           On GDM, LightDM and SDDM, it will also be used as a session for auto-login.
+
+          Set this option to empty string to get an error with a list of currently available sessions.
         '';
       };
 
