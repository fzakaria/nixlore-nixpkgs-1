From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] osu-lazer: 2024.1219.2 -> 2024.1224.1
Date: Tue, 24 Dec 2024 16:35:57 +0000
Message-ID: <367956.patch.c63f77dd4469@nixpkgs.nixlore.dev>
In-Reply-To: <367956@nixpkgs.nixlore.dev>
References: <367956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367956/commits/c63f77dd44691f38e32b9b6c514e590d6ea7176b
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osu-lazer/deps.json   | 24 ++++++++++++------------
 pkgs/by-name/os/osu-lazer/package.nix |  4 ++--
 2 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/os/osu-lazer/deps.json b/pkgs/by-name/os/osu-lazer/deps.json
index 0e7be190c28d..20e4fd1fbccf 100644
--- a/pkgs/by-name/os/osu-lazer/deps.json
+++ b/pkgs/by-name/os/osu-lazer/deps.json
@@ -581,23 +581,23 @@
   },
   {
     "pname": "OpenTabletDriver",
-    "version": "0.6.4",
-    "hash": "sha256-tTk8ezYrMs/Kj+snMvWq9Ae7WLU4pq5NpFHEZV8WjJM="
+    "version": "0.6.5",
+    "hash": "sha256-tn24wONDXJOL3lhSOGI1ZS1sVsdKGr798r35DgmU+pA="
   },
   {
     "pname": "OpenTabletDriver.Configurations",
-    "version": "0.6.4",
-    "hash": "sha256-9QqvSck5Ofn3clWQzwGoTHX6k5d1nUxjD56UeIBx+1A="
+    "version": "0.6.5",
+    "hash": "sha256-+6y3GkGaIYqEgzAV/Q04vxvB5UyrsT7NQR5mIWOIhCI="
   },
   {
     "pname": "OpenTabletDriver.Native",
-    "version": "0.6.4",
-    "hash": "sha256-4vNnamnIVNpVBOPXyyJcbj0pe/aixGLmvXzq3vkUXMs="
+    "version": "0.6.5",
+    "hash": "sha256-QLWzpV1YeMozcR38guHv5rT8cNnuwm92NGAvdXua1U4="
   },
   {
     "pname": "OpenTabletDriver.Plugin",
-    "version": "0.6.4",
-    "hash": "sha256-9jORi42+oYFdNEin9lYWMBGrktyTBMAl5sfr1jxAbVE="
+    "version": "0.6.5",
+    "hash": "sha256-czzfFsCBu9989ML7FvDUZrBtaf3K4bBhmuaU9Y1h3vk="
   },
   {
     "pname": "PolySharp",
@@ -636,8 +636,8 @@
   },
   {
     "pname": "ppy.osu.Framework",
-    "version": "2024.1206.0",
-    "hash": "sha256-2XouXC/uahqY1ldHvNWyobxGYXEQJky65g8EL7fL5Zw="
+    "version": "2024.1224.0",
+    "hash": "sha256-Ci0tblihnKxv8c0vgYvTDTfu2Fl6huEsl/2/SDdh5CQ="
   },
   {
     "pname": "ppy.osu.Framework.NativeLibs",
@@ -651,8 +651,8 @@
   },
   {
     "pname": "ppy.osu.Game.Resources",
-    "version": "2024.1219.1",
-    "hash": "sha256-KyZeNkTissfZAusvWYUdZ3+YujrcTfkZDyzt99i4fkg="
+    "version": "2024.1224.0",
+    "hash": "sha256-EtruxGvWQQzWGtpQAb58j6Hdsv2GKNf/eSwPV3qti/Q="
   },
   {
     "pname": "ppy.osuTK.NS20",
diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
index 417b890b8b9a..f375bd2a3ddd 100644
--- a/pkgs/by-name/os/osu-lazer/package.nix
+++ b/pkgs/by-name/os/osu-lazer/package.nix
@@ -21,13 +21,13 @@
 
 buildDotnetModule rec {
   pname = "osu-lazer";
-  version = "2024.1219.2";
+  version = "2024.1224.1";
 
   src = fetchFromGitHub {
     owner = "ppy";
     repo = "osu";
     tag = version;
-    hash = "sha256-uRaMVd3FH6094MxplLNG0JJnO+7s805TI0aeDN/rRVY=";
+    hash = "sha256-T9KYb+fVcCWtb33ImHyoipJqsLr2em4GoYyvsSgIWx0=";
   };
 
   projectFile = "osu.Desktop/osu.Desktop.csproj";
