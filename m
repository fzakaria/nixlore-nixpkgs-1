From: "carschandler" <92899389+carschandler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] `rev` -> `tag`
Date: Wed, 02 Apr 2025 03:17:19 +0000
Message-ID: <395364.patch.ab6b2499bd6f@nixpkgs.nixlore.dev>
In-Reply-To: <395364@nixpkgs.nixlore.dev>
References: <395364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395364/commits/ab6b2499bd6f3d7e7bfbb0240b683d34968872b7
X-GitHub-Login: carschandler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never meant to change it
---
 pkgs/by-name/li/livekit-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/livekit-cli/package.nix b/pkgs/by-name/li/livekit-cli/package.nix
index e340cfc0bd24..e3baaabe5ae3 100644
--- a/pkgs/by-name/li/livekit-cli/package.nix
+++ b/pkgs/by-name/li/livekit-cli/package.nix
@@ -11,7 +11,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "livekit";
     repo = "livekit-cli";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-Ta6IAkx84BBF3xptFYju6XGyYb67mx9PTADnlOGa1D0=";
   };
 
