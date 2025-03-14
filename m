From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] home-assistant-custom-components.dirigera_platform: 2.6.6 -> 2.6.8
Date: Fri, 14 Mar 2025 12:33:22 +0000
Message-ID: <389799.patch.3e43a042a7f8@nixpkgs.nixlore.dev>
In-Reply-To: <389799@nixpkgs.nixlore.dev>
References: <389799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389799/commits/3e43a042a7f8f0adca6e0b93ed200d05f57fc1e5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sanjoyg/dirigera_platform/compare/2.6.6...2.6.8
---
 .../custom-components/dirigera_platform/package.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/dirigera_platform/package.nix b/pkgs/servers/home-assistant/custom-components/dirigera_platform/package.nix
index 095fd4b5cd8c..43fff7a6fde3 100644
--- a/pkgs/servers/home-assistant/custom-components/dirigera_platform/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/dirigera_platform/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "sanjoyg";
   domain = "dirigera_platform";
-  version = "2.6.6";
+  version = "2.6.8";
 
   src = fetchFromGitHub {
     owner = "sanjoyg";
     repo = "dirigera_platform";
     rev = version;
-    hash = "sha256-OoTmEVjo6pzFQ5uoZOcmpOhVUoM2DM8HBAvJA58zjAU=";
+    hash = "sha256-FNcGl6INQlVP+P3qmExWLI1ALh9ZacjJAbNKRtgM3ms=";
   };
 
   postPatch = ''
