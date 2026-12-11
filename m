From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.localthings: 0.37.0 -> 0.41.0
Date: Fri, 11 Dec 2026 19:52:21 +0000
Message-ID: <600983.patch.dda90e1e062b@nixpkgs.nixlore.dev>
In-Reply-To: <600983@nixpkgs.nixlore.dev>
References: <600983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600983/commits/dda90e1e062bd058a234f6a96ef6c7de0dc3b559
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../home-assistant/custom-components/localthings/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/localthings/package.nix b/pkgs/servers/home-assistant/custom-components/localthings/package.nix
index 75e6f9a5fa39..060da46a4c1f 100644
--- a/pkgs/servers/home-assistant/custom-components/localthings/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/localthings/package.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "mbillow";
   domain = "localthings";
-  version = "0.37.0";
+  version = "0.41.0";
 
   src = fetchFromGitHub {
     owner = "mbillow";
     repo = "localthings";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pRdGcGEliZjyQJHPZVRuToD5Hv5Sz62tiFWgGyzW/ko=";
+    hash = "sha256-PME2iirhA/15EA6quaFzuQxA9cCJKmRxjnu9H5xUfnc=";
   };
 
   dependencies = [
