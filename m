From: "datafoo" <34766150+datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mosquitto: fetch repo with its explicit name
Date: Fri, 18 Oct 2024 07:40:23 +0000
Message-ID: <349473.patch.348d9d041445@nixpkgs.nixlore.dev>
In-Reply-To: <349473@nixpkgs.nixlore.dev>
References: <349473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349473/commits/348d9d0414457fb0e0bb7634a15d6ce0a71e0271
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #277994
---
 pkgs/servers/mqtt/mosquitto/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/mqtt/mosquitto/default.nix b/pkgs/servers/mqtt/mosquitto/default.nix
index a6448045665e..3ac1f5e7dd1b 100644
--- a/pkgs/servers/mqtt/mosquitto/default.nix
+++ b/pkgs/servers/mqtt/mosquitto/default.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "eclipse";
-    repo = pname;
+    repo = "mosquitto";
     rev = "v${version}";
     hash = "sha256-Vs0blV2IhnlEAm0WtOartz+0vLesJfp78FNJCivRxHk=";
   };
