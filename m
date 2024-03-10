From: "Kiara Grouwstra" <kiara.grouwstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] consul-alerts: add meta.mainProgram
Date: Sun, 10 Mar 2024 13:15:21 +0000
Message-ID: <294733.patch.bbd42fbc136d@nixpkgs.nixlore.dev>
In-Reply-To: <294733@nixpkgs.nixlore.dev>
References: <294733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294733/commits/bbd42fbc136d9339220744a020679fbb5b14ad90
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see #219567

(cherry picked from commit 0bc1ec86a795308f8d502817d1daf42cd8b606fd)
---
 pkgs/servers/monitoring/consul-alerts/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/monitoring/consul-alerts/default.nix b/pkgs/servers/monitoring/consul-alerts/default.nix
index 4cf5f6b80682..23bf58c98e59 100644
--- a/pkgs/servers/monitoring/consul-alerts/default.nix
+++ b/pkgs/servers/monitoring/consul-alerts/default.nix
@@ -17,6 +17,7 @@ buildGoPackage rec {
   };
 
   meta = with lib; {
+    mainProgram = "consul-alerts";
     description = "An extendable open source continuous integration server";
     homepage = "https://github.com/AcalephStorage/consul-alerts";
     # As per README
