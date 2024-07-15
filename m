From: "Joshua Manchester" <JManch@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.frigate: 5.1.0 -> 5.2.0
Date: Mon, 15 Jul 2024 17:17:44 +0000
Message-ID: <327426.patch.6a47bb2ca49c@nixpkgs.nixlore.dev>
In-Reply-To: <327426@nixpkgs.nixlore.dev>
References: <327426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327426/commits/6a47bb2ca49c9c650a3a1845efc9703dfb5f4173
X-GitHub-Login: JManch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/blakeblackshear/frigate-hass-integration/releases/tag/v5.2.0
---
 .../home-assistant/custom-components/frigate/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/frigate/default.nix b/pkgs/servers/home-assistant/custom-components/frigate/default.nix
index 0065c94b6ebc..b32706f3eaa1 100644
--- a/pkgs/servers/home-assistant/custom-components/frigate/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/frigate/default.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "presto8";
   domain = "frigate";
-  version = "5.1.0";
+  version = "5.2.0";
 
   src = fetchFromGitHub {
     owner = "blakeblackshear";
     repo = "frigate-hass-integration";
     rev = "v${version}";
-    hash = "sha256-6W9U0Q0wW36RsErvtFQo1sc1AF7js6MMHxgMQcDFexw=";
+    hash = "sha256-OWpOYNVzowdn0iZfJwhdMrAYeqDpNJvSwHpsJX9fDk4=";
   };
 
   propagatedBuildInputs = [
