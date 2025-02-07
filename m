From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/home-assistant: use full path for option in description
Date: Fri, 07 Feb 2025 16:11:00 +0000
Message-ID: <380127.patch.a7cb5b1ba574@nixpkgs.nixlore.dev>
In-Reply-To: <380127@nixpkgs.nixlore.dev>
References: <380127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380127/commits/a7cb5b1ba5746d3f3e84a77a730d750a1ecb831d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/home-automation/home-assistant.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index 2f59cc25ce78..0ea92b8f27bd 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -517,7 +517,7 @@ in {
             description = ''
               List of ${domain}
               [blueprints](https://www.home-assistant.io/docs/blueprint/) to
-              install into {file}`''${configDir}/blueprints/${domain}`.
+              install into {file}`''${config.services.home-assistant.configDir}/blueprints/${domain}`.
             '';
             example =
               if domain == "automation" then
