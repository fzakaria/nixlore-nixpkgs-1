From: "Arjun31415" <arjunp0710@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jackett:0.21.1234 - > 0.21.1293 Release: https://github.com/Jackett/Jackett/releases/tag/v0.21.1293
Date: Sat, 02 Dec 2023 15:23:33 +0000
Message-ID: <271695.patch.19d3d9034e5d@nixpkgs.nixlore.dev>
In-Reply-To: <271695@nixpkgs.nixlore.dev>
References: <271695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271695/commits/19d3d9034e5d2dcef078f92b9f49f75ebb8b6b66
X-GitHub-Login: Arjun31415
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jackett/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index c6ae81e77321..c0e37aef6874 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -9,13 +9,13 @@
 
 buildDotnetModule rec {
   pname = "jackett";
-  version = "0.21.1234";
+  version = "0.21.1293";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    hash = "sha512-kI5HxBCx9moxnw90tqRLJ/muULEUOqIGcfWlFmgFwuOsOIoLc3arY1HDjRzeBDLYuz8BiG99lXUeAa5eHB3+Wg==";
+    hash = "sha512-YSXn6Xzer2frdnVUK3kA0SxuGtrwxwIR3d4b8yruwCUQXcUywg0W4mtsXnq55Smfy9Viix2W+35ygibDToSAXQ==";
   };
 
   projectFile = "src/Jackett.Server/Jackett.Server.csproj";
