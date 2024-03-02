From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/audio/lv2lint/default.nix
Date: Sat, 02 Mar 2024 22:56:13 +0000
Message-ID: <292904.patch.dfcaf3b13e9f@nixpkgs.nixlore.dev>
In-Reply-To: <292904@nixpkgs.nixlore.dev>
References: <292904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292904/commits/dfcaf3b13e9feb1c86834b7b5ea34b4818dc2e5c
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/lv2lint/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/lv2lint/default.nix b/pkgs/applications/audio/lv2lint/default.nix
index 84e87279cbba..85d373390562 100644
--- a/pkgs/applications/audio/lv2lint/default.nix
+++ b/pkgs/applications/audio/lv2lint/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.16.2";
 
   src = fetchFromSourcehut {
-    domain = "git.open-music-kontrollers.ch";
+    domain = "open-music-kontrollers.ch";
     owner = "~hp";
     repo = "lv2lint";
     rev = finalAttrs.version;
