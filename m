From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-assistant-custom-components.dwd: 2024.4.0 -> 2024.9.0
Date: Mon, 16 Sep 2024 18:52:05 +0000
Message-ID: <342371.patch.15d876ada1ef@nixpkgs.nixlore.dev>
In-Reply-To: <342371@nixpkgs.nixlore.dev>
References: <342371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342371/commits/15d876ada1efaefb595f628f8929d389e14e64de
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hg1337/homeassistant-dwd/releases/tag/2024.9.0

diff: https://github.com/hg1337/homeassistant-dwd/compare/2024.4.0...2024.9.0
---
 pkgs/servers/home-assistant/custom-components/dwd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/dwd/default.nix b/pkgs/servers/home-assistant/custom-components/dwd/default.nix
index a7b1da7bddea..cc66e00423c5 100644
--- a/pkgs/servers/home-assistant/custom-components/dwd/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/dwd/default.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "hg1337";
   domain = "dwd";
-  version = "2024.4.0";
+  version = "2024.9.0";
 
   src = fetchFromGitHub {
     owner = "hg1337";
     repo = "homeassistant-dwd";
     rev = version;
-    hash = "sha256-2bmLEBt6031p9SN855uunq7HrRJ9AFokw8t4CSBidTM=";
+    hash = "sha256-9zS6ufy7tYt1KwFeqdg0Az8xz3x5UzU9ZO9aOyWjdQE=";
   };
 
   dependencies = [ defusedxml ];
