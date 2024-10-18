From: "datafoo" <34766150+datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mosquitto: add `meta.mainProgram` attribute
Date: Fri, 18 Oct 2024 07:40:25 +0000
Message-ID: <349473.patch.9549f7ad3023@nixpkgs.nixlore.dev>
In-Reply-To: <349473@nixpkgs.nixlore.dev>
References: <349473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349473/commits/9549f7ad3023cb99880fac61966b7ee76430af86
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mqtt/mosquitto/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/mqtt/mosquitto/default.nix b/pkgs/servers/mqtt/mosquitto/default.nix
index 62a57ef28ef8..83cd922bc517 100644
--- a/pkgs/servers/mqtt/mosquitto/default.nix
+++ b/pkgs/servers/mqtt/mosquitto/default.nix
@@ -90,5 +90,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.epl10;
     maintainers = [ lib.maintainers.peterhoeg ];
     platforms = lib.platforms.unix;
+    mainProgram = "mosquitto";
   };
 }
