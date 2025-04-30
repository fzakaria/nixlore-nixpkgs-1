From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.livekit-api: 1.0.2 -> 1.0.6
Date: Wed, 30 Apr 2025 00:43:54 +0000
Message-ID: <402942.patch.41cbe4e5996a@nixpkgs.nixlore.dev>
In-Reply-To: <402942@nixpkgs.nixlore.dev>
References: <402942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402942/commits/41cbe4e5996a462d48fd8054e5db7c9b1c957617
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/livekit-api/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/livekit-api/default.nix b/pkgs/development/python-modules/livekit-api/default.nix
index 6a95357173bd..b9302512e6a8 100644
--- a/pkgs/development/python-modules/livekit-api/default.nix
+++ b/pkgs/development/python-modules/livekit-api/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "livekit-api";
-  version = "1.0.2";
+  version = "1.0.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "livekit";
     repo = "python-sdks";
-    tag = "api-v${version}";
-    hash = "sha256-QFUCMqRshEid08IbNjyvJvJSVhYfVJRjvXjSTlNlzlU=";
+    tag = "rtc-v${version}";
+    hash = "sha256-iIqyfiWV6lH7t5n4Jk8faOn/HIg3/iWF8D7f9sAjhhg=";
   };
 
   pypaBuildFlags = [ "livekit-api" ];
