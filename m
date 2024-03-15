From: "9R" <github@9-r.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/servers/home-assistant/custom-components/omnik_inverter/default.nix
Date: Fri, 15 Mar 2024 06:42:33 +0000
Message-ID: <296085.patch.da3b49636007@nixpkgs.nixlore.dev>
In-Reply-To: <296085@nixpkgs.nixlore.dev>
References: <296085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296085/commits/da3b496360072568aa519e0727c8270da7e68357
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Martin Weinelt <mweinelt@users.noreply.github.com>
---
 .../home-assistant/custom-components/omnik_inverter/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/omnik_inverter/default.nix b/pkgs/servers/home-assistant/custom-components/omnik_inverter/default.nix
index a8338f0ba632..a0a33f644bac 100644
--- a/pkgs/servers/home-assistant/custom-components/omnik_inverter/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/omnik_inverter/default.nix
@@ -20,6 +20,8 @@ buildHomeAssistantComponent rec {
     omnikinverter
   ];
 
+  doCheck = false; # no tests
+
   meta = with lib; {
     changelog = "https://github.com/robbinjanssen/home-assistant-omnik-inverter/releases/tag/v${version}";
     description = "The Omnik Inverter integration will scrape data from an Omnik inverter connected to your local network";
