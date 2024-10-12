From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pantheon.switchboard-plug-datetime: 8.0.0 -> 8.1.0
Date: Sat, 12 Oct 2024 13:09:45 +0000
Message-ID: <348087.patch.a6fcbb44549b@nixpkgs.nixlore.dev>
In-Reply-To: <348087@nixpkgs.nixlore.dev>
References: <348087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348087/commits/a6fcbb44549b2a30997919ad7b627c9cde15b789
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/switchboard-plug-datetime/compare/8.0.0...8.1.0
---
 .../pantheon/apps/switchboard-plugs/datetime/default.nix    | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/datetime/default.nix b/pkgs/desktops/pantheon/apps/switchboard-plugs/datetime/default.nix
index 5b874aca3d86..5f6874f49b9b 100644
--- a/pkgs/desktops/pantheon/apps/switchboard-plugs/datetime/default.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard-plugs/datetime/default.nix
@@ -9,6 +9,7 @@
 , vala
 , libadwaita
 , libgee
+, libical
 , granite7
 , gtk4
 , libxml2
@@ -18,13 +19,13 @@
 
 stdenv.mkDerivation rec {
   pname = "switchboard-plug-datetime";
-  version = "8.0.0";
+  version = "8.1.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = pname;
     rev = version;
-    sha256 = "sha256-PE1ig8p9H4MfipIpN3ubXAJNzLwGVW89adn+SF3rEuQ=";
+    sha256 = "sha256-VOL0F0obuXVz0G5hMI/hpUf2T3H8XUw64wu4MxRi57g=";
   };
 
   patches = [
@@ -47,6 +48,7 @@ stdenv.mkDerivation rec {
     gtk4
     libadwaita
     libgee
+    libical
     switchboard
   ];
 
