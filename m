From: "nixupp" <nixos@supporter.addy.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/openwebui: add link to description
Date: Tue, 13 Aug 2024 12:20:44 +0000
Message-ID: <334371.patch.876cfeddfc90@nixpkgs.nixlore.dev>
In-Reply-To: <334371@nixpkgs.nixlore.dev>
References: <334371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334371/commits/876cfeddfc90a617f7c13ee1f60247d6eb4250dc
X-GitHub-Login: nixupp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/open-webui.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/open-webui.nix b/nixos/modules/services/misc/open-webui.nix
index b4016d03f675..e2ed7080c922 100644
--- a/nixos/modules/services/misc/open-webui.nix
+++ b/nixos/modules/services/misc/open-webui.nix
@@ -54,7 +54,10 @@ in
             WEBUI_AUTH = "False";
           }
         '';
-        description = "Extra environment variables for Open-WebUI";
+        description = ''
+          Extra environment variables for Open-WebUI.
+          For more details see https://docs.openwebui.com/getting-started/env-configuration/
+        '';
       };
 
       openFirewall = lib.mkOption {
