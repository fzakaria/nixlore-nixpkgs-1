From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant-custom-components.tuya_local: 2024.6.0 -> 2024.8.0
Date: Tue, 03 Sep 2024 19:07:30 +0000
Message-ID: <339321.patch.8b883dc1d276@nixpkgs.nixlore.dev>
In-Reply-To: <339321@nixpkgs.nixlore.dev>
References: <339321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339321/commits/8b883dc1d2764d04529f7566e154b3c9489a64ee
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/make-all/tuya-local/compare/refs/tags/2024.6.0...2024.8.0

Changelog: https://github.com/make-all/tuya-local/releases/tag/2024.8.0
---
 .../home-assistant/custom-components/tuya_local/default.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/tuya_local/default.nix b/pkgs/servers/home-assistant/custom-components/tuya_local/default.nix
index 7d72209c57b0..a097dac5d6ef 100644
--- a/pkgs/servers/home-assistant/custom-components/tuya_local/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/tuya_local/default.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent rec {
   owner = "make-all";
   domain = "tuya_local";
-  version = "2024.6.0";
+  version = "2024.8.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "tuya-local";
     rev = "refs/tags/${version}";
-    hash = "sha256-OLR/KFoXKqL7r7S97VpyoVHdbLfOyWU50aK6c0QhqyE=";
+    hash = "sha256-IHTWcNxmNXJk7SNnrLNFbaXJQSg6VYkAgAVmyt3JmRw=";
   };
 
   dependencies = [
