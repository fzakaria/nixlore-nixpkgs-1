From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.dwd: 2024.11.0 -> 2025.5.0
Date: Sun, 18 May 2025 11:57:46 +0000
Message-ID: <408356.patch.237d61b1a250@nixpkgs.nixlore.dev>
In-Reply-To: <408356@nixpkgs.nixlore.dev>
References: <408356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408356/commits/237d61b1a250c0f0cf0b32e9ac7e115d10fec054
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hg1337/homeassistant-dwd/compare/2024.11.0...2025.5.0
(cherry picked from commit 6a4dee9a111fec5fa6fdb9c3968f877fa75a594b)
---
 pkgs/servers/home-assistant/custom-components/dwd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/dwd/package.nix b/pkgs/servers/home-assistant/custom-components/dwd/package.nix
index 9968ba73fc35..247e18106af3 100644
--- a/pkgs/servers/home-assistant/custom-components/dwd/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/dwd/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "hg1337";
   domain = "dwd";
-  version = "2024.11.0";
+  version = "2025.5.0";
 
   src = fetchFromGitHub {
     owner = "hg1337";
     repo = "homeassistant-dwd";
     rev = version;
-    hash = "sha256-v5xSIUW8EMTdLY66yZ31cR/1DWVvn85CfIl/Y4xpXiw=";
+    hash = "sha256-CuoHVgk4jWDEe3OkzFCok8YqVkWLJF6Rl7i/SDeSU50=";
   };
 
   dependencies = [ defusedxml ];
