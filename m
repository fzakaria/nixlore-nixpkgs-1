From: "Joshua Manchester" <JManch@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.adaptive_lighting: 1.19.1 -> 1.22.0
Date: Sat, 15 Jun 2024 21:39:30 +0000
Message-ID: <320142.patch.9a2ff70471b9@nixpkgs.nixlore.dev>
In-Reply-To: <320142@nixpkgs.nixlore.dev>
References: <320142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320142/commits/9a2ff70471b9b566c2912d4997dacd3206306ed7
X-GitHub-Login: JManch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/basnijholt/adaptive-lighting/releases/tag/1.20.0
https://github.com/basnijholt/adaptive-lighting/releases/tag/1.21.0
https://github.com/basnijholt/adaptive-lighting/releases/tag/1.21.1
https://github.com/basnijholt/adaptive-lighting/releases/tag/1.21.2
https://github.com/basnijholt/adaptive-lighting/releases/tag/1.21.3
https://github.com/basnijholt/adaptive-lighting/releases/tag/1.22.0
---
 .../custom-components/adaptive_lighting/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/adaptive_lighting/default.nix b/pkgs/servers/home-assistant/custom-components/adaptive_lighting/default.nix
index 1d2ae2228a5b..9c35395d3e98 100644
--- a/pkgs/servers/home-assistant/custom-components/adaptive_lighting/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/adaptive_lighting/default.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "basnijholt";
   domain = "adaptive_lighting";
-  version = "1.19.1";
+  version = "1.22.0";
 
   src = fetchFromGitHub {
     owner = "basnijholt";
     repo = "adaptive-lighting";
     rev = "refs/tags/${version}";
-    hash = "sha256-AZsloE1vNQ9o2pg878J6I5qYXyI4fqYEvr18SrTocWo=";
+    hash = "sha256-k5pCgPM5xjVfWjOcr0UDFzYl/8z7yUwgYdBmC3+2F5k=";
   };
 
   propagatedBuildInputs = [
