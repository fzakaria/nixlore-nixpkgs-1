From: "Ferdinand Bachmann" <ferdinand.bachmann@yrlf.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wl-mirror: 0.15.0 -> 0.16.0
Date: Mon, 29 Jan 2024 17:01:26 +0000
Message-ID: <284806.patch.770b8f017055@nixpkgs.nixlore.dev>
In-Reply-To: <284806@nixpkgs.nixlore.dev>
References: <284806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284806/commits/770b8f01705587ce20e905c5d339de287c2ff615
X-GitHub-Login: Ferdi265
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/wl-mirror/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/wayland/wl-mirror/default.nix b/pkgs/tools/wayland/wl-mirror/default.nix
index a1640a8a0cef..1e652bdcb6ae 100644
--- a/pkgs/tools/wayland/wl-mirror/default.nix
+++ b/pkgs/tools/wayland/wl-mirror/default.nix
@@ -28,13 +28,13 @@ in
 
 stdenv.mkDerivation rec {
   pname = "wl-mirror";
-  version = "0.15.0";
+  version = "0.16.0";
 
   src = fetchFromGitHub {
     owner = "Ferdi265";
     repo = "wl-mirror";
     rev = "v${version}";
-    hash = "sha256-XZfe3UqcnpXuCsM4xulayB4I+jnLkHuW2EEiWWTOxls=";
+    hash = "sha256-RYI8UDJQnhWQc/3fO0n1D3gpPPkSKkdwmSdswGvJdYM=";
   };
 
   strictDeps = true;
