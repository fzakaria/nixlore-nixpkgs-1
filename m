From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] museum: 0.9.46 -> 0.9.53
Date: Thu, 07 Nov 2024 11:49:18 +0000
Message-ID: <354212.patch.047c4367c7b7@nixpkgs.nixlore.dev>
In-Reply-To: <354212@nixpkgs.nixlore.dev>
References: <354212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354212/commits/047c4367c7b7128ff84736d52e2a4777af731027
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/museum/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/museum/package.nix b/pkgs/by-name/mu/museum/package.nix
index 0ef76ad53e83..c8fac5e81d1d 100644
--- a/pkgs/by-name/mu/museum/package.nix
+++ b/pkgs/by-name/mu/museum/package.nix
@@ -7,15 +7,15 @@
 
 buildGoModule rec {
 
-  version = "photos-v0.9.46";
+  version = "0.9.53";
   pname = "museum";
 
   src = fetchFromGitHub {
     owner = "ente-io";
     repo = "ente";
     sparseCheckout = [ "server" ];
-    rev = version;
-    hash = "sha256-dJCZxQLnKb+mFG0iaYNrXyDSaslqKdPTXMK4KwvqBd8=";
+    rev = "photos-v${version}";
+    hash = "sha256-aczWqK6Zymvl46fHN6QXT0f5V2lpC+8kpSbEoTiP+7k=";
   };
 
   sourceRoot = "${src.name}/server";
