From: "Joshua Manchester" <JManch@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.miele: 2024.3.0 -> 2024.8.1
Date: Mon, 07 Oct 2024 21:29:28 +0000
Message-ID: <347176.patch.548d92c29e20@nixpkgs.nixlore.dev>
In-Reply-To: <347176@nixpkgs.nixlore.dev>
References: <347176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347176/commits/548d92c29e2006525f0fbc2162463974e320a375
X-GitHub-Login: JManch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/astrandb/miele/releases/tag/v2024.5.0
https://github.com/astrandb/miele/releases/tag/v2024.8.0
https://github.com/astrandb/miele/releases/tag/v2024.8.1
---
 .../home-assistant/custom-components/miele/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/miele/default.nix b/pkgs/servers/home-assistant/custom-components/miele/default.nix
index 408530620548..3b05b714a891 100644
--- a/pkgs/servers/home-assistant/custom-components/miele/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/miele/default.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "astrandb";
   domain = "miele";
-  version = "2024.3.0";
+  version = "2024.8.1";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = domain;
     rev = "refs/tags/v${version}";
-    hash = "sha256-J9n4PFcd87L301B2YktrLcxp5Vu1HwDeCYnrMEJ0+TA=";
+    hash = "sha256-XwaOQJvosCUXMZYrKX7sMWJIrMx36RhuVYUq163vvNg=";
   };
 
   propagatedBuildInputs = [
