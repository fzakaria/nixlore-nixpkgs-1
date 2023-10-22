From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] qdmr: sha256 -> hash
Date: Sun, 22 Oct 2023 19:52:55 +0000
Message-ID: <262801.patch.5bf624cf9a1e@nixpkgs.nixlore.dev>
In-Reply-To: <262801@nixpkgs.nixlore.dev>
References: <262801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262801/commits/5bf624cf9a1ea23fdd0a7b7df842fd7b15588ce6
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/qdmr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/radio/qdmr/default.nix b/pkgs/applications/radio/qdmr/default.nix
index 440c1c955ab0..ed3fa1715f75 100644
--- a/pkgs/applications/radio/qdmr/default.nix
+++ b/pkgs/applications/radio/qdmr/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     owner = "hmatuschek";
     repo = "qdmr";
     rev = "v${version}";
-    sha256 = "sha256-YLGsKGcKIPd0ihd5IzlT71dYkxZfeH7BpnKQMEyY8dI=";
+    hash = "sha256-YLGsKGcKIPd0ihd5IzlT71dYkxZfeH7BpnKQMEyY8dI=";
   };
 
   nativeBuildInputs = [
