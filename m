From: "carschandler" <92899389+carschandler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] livekit-cli: 1.5.1 -> 2.4.1
Date: Wed, 02 Apr 2025 03:17:17 +0000
Message-ID: <395364.patch.29bff92bd707@nixpkgs.nixlore.dev>
In-Reply-To: <395364@nixpkgs.nixlore.dev>
References: <395364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395364/commits/29bff92bd707bb455eaa7cd577dae566c982236f
X-GitHub-Login: carschandler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NOTE: executable name has changed from `livekit-cli` to `lk`
---
 pkgs/by-name/li/livekit-cli/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/livekit-cli/package.nix b/pkgs/by-name/li/livekit-cli/package.nix
index ea9716c6fd70..e340cfc0bd24 100644
--- a/pkgs/by-name/li/livekit-cli/package.nix
+++ b/pkgs/by-name/li/livekit-cli/package.nix
@@ -6,24 +6,24 @@
 
 buildGoModule rec {
   pname = "livekit-cli";
-  version = "1.5.1";
+  version = "2.4.1";
 
   src = fetchFromGitHub {
     owner = "livekit";
     repo = "livekit-cli";
     rev = "v${version}";
-    hash = "sha256-J5tg3nm2pEemEZcIpObcxH+G4ByzvUtoSyy92CcWr6M=";
+    hash = "sha256-Ta6IAkx84BBF3xptFYju6XGyYb67mx9PTADnlOGa1D0=";
   };
 
-  vendorHash = "sha256-ywHTIuiZaoY3p7hTsnImcCpuwMXHQZcnRsWerIlOU4o=";
+  vendorHash = "sha256-hLaH9/ylA+MHaFaS64jOZOyg3AxDziL5y/tOjxQglKk=";
 
-  subPackages = [ "cmd/livekit-cli" ];
+  subPackages = [ "cmd/lk" ];
 
   meta = with lib; {
     description = "Command line interface to LiveKit";
     homepage = "https://livekit.io/";
     license = licenses.asl20;
     maintainers = with maintainers; [ mgdelacroix ];
-    mainProgram = "livekit-cli";
+    mainProgram = "lk";
   };
 }
