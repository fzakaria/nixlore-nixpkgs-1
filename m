From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] galene: 0.9.1 -> 0.95
Date: Mon, 09 Dec 2024 12:57:22 +0000
Message-ID: <363560.patch.125a710feb30@nixpkgs.nixlore.dev>
In-Reply-To: <363560@nixpkgs.nixlore.dev>
References: <363560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363560/commits/125a710feb30bb96aa75e8d65fbb40553c79c6b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/galene/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/galene/package.nix b/pkgs/by-name/ga/galene/package.nix
index 6bc8b9fdc23f..c66cdc9338e5 100644
--- a/pkgs/by-name/ga/galene/package.nix
+++ b/pkgs/by-name/ga/galene/package.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "galene";
-  version = "0.9.1";
+  version = "0.95";
 
   src = fetchFromGitHub {
     owner = "jech";
     repo = "galene";
     rev = "galene-${version}";
-    hash = "sha256-Ky38PM9HX1jV1LTMUeqaY8fUjZAxe4uK52YKQF8WOMA=";
+    hash = "sha256-eb4oJbsoQoc7ZhlAeg/wEb+8eguKldeKmDN4bc2mXJQ=";
   };
 
-  vendorHash = "sha256-U8DH3b2KbFQbEV+7suVsBiTA42FEl6DebH+GJDaH6aE=";
+  vendorHash = "sha256-zf0MBKL7ygM6OAZi6PfsJcxf33qMGY5G6cA4SOM798I=";
 
   ldflags = [ "-s" "-w" ];
   preCheck = "export TZ=UTC";
