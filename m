From: "Edward Betts" <edward@4angle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant.frontend: Update homepage and description
Date: Fri, 16 Aug 2024 15:50:28 +0000
Message-ID: <335145.patch.a48be315e12d@nixpkgs.nixlore.dev>
In-Reply-To: <335145@nixpkgs.nixlore.dev>
References: <335145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335145/commits/a48be315e12d6055bb7bcf2cd862507aff669a74
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/frontend.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/frontend.nix b/pkgs/servers/home-assistant/frontend.nix
index 6a25625374a8..480b23216e3f 100644
--- a/pkgs/servers/home-assistant/frontend.nix
+++ b/pkgs/servers/home-assistant/frontend.nix
@@ -22,8 +22,8 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = with lib; {
-    description = "Polymer frontend for Home Assistant";
-    homepage = "https://github.com/home-assistant/home-assistant-polymer";
+    description = "Frontend for Home Assistant";
+    homepage = "https://github.com/home-assistant/frontend";
     license = licenses.asl20;
     maintainers = teams.home-assistant.members;
   };
