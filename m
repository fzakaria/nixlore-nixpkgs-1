From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.livekit-api: 1.0.2 -> 1.0.7
Date: Sat, 03 May 2025 03:35:17 +0000
Message-ID: <403806.patch.6ef9faba987a@nixpkgs.nixlore.dev>
In-Reply-To: <403806@nixpkgs.nixlore.dev>
References: <403806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403806/commits/6ef9faba987aa5d74e1f89a11ed502876ff91ed3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/livekit-api/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/livekit-api/default.nix b/pkgs/development/python-modules/livekit-api/default.nix
index 6a95357173bd..9da30f0307b0 100644
--- a/pkgs/development/python-modules/livekit-api/default.nix
+++ b/pkgs/development/python-modules/livekit-api/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "livekit-api";
-  version = "1.0.2";
+  version = "1.0.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "livekit";
     repo = "python-sdks";
-    tag = "api-v${version}";
-    hash = "sha256-QFUCMqRshEid08IbNjyvJvJSVhYfVJRjvXjSTlNlzlU=";
+    tag = "rtc-v${version}";
+    hash = "sha256-sPcPLVEhQCSd0jxTBwUOiS4EUrOKOfDfV31ZwA4iStI=";
   };
 
   pypaBuildFlags = [ "livekit-api" ];
