From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.illuminance: 5.8.1 -> 5.9.1
Date: Sat, 12 Dec 2026 07:33:31 +0000
Message-ID: <601185.patch.efdb7bbc3b57@nixpkgs.nixlore.dev>
In-Reply-To: <601185@nixpkgs.nixlore.dev>
References: <601185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601185/commits/efdb7bbc3b57b7afdedf6950bdc32e3e96a03174
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/illuminance/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/illuminance/package.nix b/pkgs/servers/home-assistant/custom-components/illuminance/package.nix
index 28c43ecf572d..5850f0dc4094 100644
--- a/pkgs/servers/home-assistant/custom-components/illuminance/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/illuminance/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "pnbruckner";
   domain = "illuminance";
-  version = "5.8.1";
+  version = "5.9.1";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "ha-illuminance";
     tag = version;
-    hash = "sha256-3wXoz9yzdhWJo5Un5SdUdk/hYssvaqdGAAuW6+QGbZk=";
+    hash = "sha256-xYHQShpLO5a5cmMzfY0qaJF9NTLhuMMPCnCvMV9rZ3I=";
   };
 
   meta = {
