From: "datafoo" <34766150+datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mosquitto: 2.0.18 -> 2.0.19
Date: Fri, 18 Oct 2024 12:47:46 +0000
Message-ID: <349530.patch.83b170e5cfab@nixpkgs.nixlore.dev>
In-Reply-To: <349530@nixpkgs.nixlore.dev>
References: <349530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349530/commits/83b170e5cfab34ea0aed8198fe9a04a12772e274
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/eclipse/mosquitto/blob/v2.0.19/ChangeLog.txt
---
 pkgs/servers/mqtt/mosquitto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/mqtt/mosquitto/default.nix b/pkgs/servers/mqtt/mosquitto/default.nix
index 83cd922bc517..59a0e7e35d0a 100644
--- a/pkgs/servers/mqtt/mosquitto/default.nix
+++ b/pkgs/servers/mqtt/mosquitto/default.nix
@@ -30,13 +30,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "mosquitto";
-  version = "2.0.18";
+  version = "2.0.19";
 
   src = fetchFromGitHub {
     owner = "eclipse";
     repo = "mosquitto";
     rev = "v${version}";
-    hash = "sha256-Vs0blV2IhnlEAm0WtOartz+0vLesJfp78FNJCivRxHk=";
+    hash = "sha256-CFfCsKL06NKgiKb1pksBMiSoH3Wz3Ots66uoZiN1y6A=";
   };
 
   patches = lib.optionals stdenv.hostPlatform.isDarwin [
