From: "datafoo" <34766150+datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mosquitto: add `meta.changelog` attribute
Date: Fri, 18 Oct 2024 07:40:24 +0000
Message-ID: <349473.patch.0c764c58a46e@nixpkgs.nixlore.dev>
In-Reply-To: <349473@nixpkgs.nixlore.dev>
References: <349473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349473/commits/0c764c58a46e6ded56e956ae2016b849a2d84aad
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mqtt/mosquitto/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/mqtt/mosquitto/default.nix b/pkgs/servers/mqtt/mosquitto/default.nix
index 3ac1f5e7dd1b..62a57ef28ef8 100644
--- a/pkgs/servers/mqtt/mosquitto/default.nix
+++ b/pkgs/servers/mqtt/mosquitto/default.nix
@@ -86,6 +86,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Open source MQTT v3.1/3.1.1/5.0 broker";
     homepage = "https://mosquitto.org/";
+    changelog = "https://github.com/eclipse/mosquitto/blob/v${version}/ChangeLog.txt";
     license = lib.licenses.epl10;
     maintainers = [ lib.maintainers.peterhoeg ];
     platforms = lib.platforms.unix;
