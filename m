From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystal-dock: 2.8 -> 2.10
Date: Sun, 16 Mar 2025 02:48:30 +0000
Message-ID: <390283.patch.9902c3fa2aa7@nixpkgs.nixlore.dev>
In-Reply-To: <390283@nixpkgs.nixlore.dev>
References: <390283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390283/commits/9902c3fa2aa7ffe66bfb4ce6857d6feb432bc084
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crystal-dock/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/crystal-dock/package.nix b/pkgs/by-name/cr/crystal-dock/package.nix
index a48b20502f64..9c47b0a1ead4 100644
--- a/pkgs/by-name/cr/crystal-dock/package.nix
+++ b/pkgs/by-name/cr/crystal-dock/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "crystal-dock";
-  version = "2.8";
+  version = "2.10";
 
   src = fetchFromGitHub {
     owner = "dangvd";
     repo = "crystal-dock";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-93rtDl+6eMXc02NO4anPMoocozMnWntMJjzMaQs8sMQ=";
+    hash = "sha256-to6+sGPhc3kKVq78HljjxeMPWQcNbJjr5FMFcREGAX8=";
   };
 
   nativeBuildInputs = [
