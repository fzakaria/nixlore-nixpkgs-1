From: "Martin Weinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/servers/home-assistant/custom-components/midea_ac_lan/package.nix
Date: Sat, 02 Nov 2024 21:00:12 +0000
Message-ID: <353216.patch.4743ca821801@nixpkgs.nixlore.dev>
In-Reply-To: <353216@nixpkgs.nixlore.dev>
References: <353216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353216/commits/4743ca82180123e1b8eafb105ba6f8962e311de7
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/midea_ac_lan/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/midea_ac_lan/package.nix b/pkgs/servers/home-assistant/custom-components/midea_ac_lan/package.nix
index cef418c949f7..98ba5281c5df 100644
--- a/pkgs/servers/home-assistant/custom-components/midea_ac_lan/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/midea_ac_lan/package.nix
@@ -16,9 +16,7 @@ buildHomeAssistantComponent rec {
     hash = "sha256-xTnbA4GztHOE61QObEJbzUSdbuSrhbcJ280DUDdM+n4=";
   };
 
-  propagatedBuildInputs = [
-    pycryptodome
-  ];
+  dependencies = [ pycryptodome ];
 
   meta = with lib; {
     description = "Auto-configure and then control your Midea M-Smart devices (Air conditioner, Fan, Water heater, Washer, etc) via local area network";
