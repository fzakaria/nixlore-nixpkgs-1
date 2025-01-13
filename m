From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] p3x-onenote: 2024.10.117 -> 2025.4.101
Date: Mon, 13 Jan 2025 17:26:13 +0000
Message-ID: <373505.patch.14de0a02267a@nixpkgs.nixlore.dev>
In-Reply-To: <373505@nixpkgs.nixlore.dev>
References: <373505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373505/commits/14de0a02267a68816fd9b8ea0e9463e18d2ffc26
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/p3/p3x-onenote/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/p3/p3x-onenote/package.nix b/pkgs/by-name/p3/p3x-onenote/package.nix
index a10c9de5ef66..1ef3ac61eb0c 100644
--- a/pkgs/by-name/p3/p3x-onenote/package.nix
+++ b/pkgs/by-name/p3/p3x-onenote/package.nix
@@ -8,7 +8,7 @@
 
 let
   pname = "p3x-onenote";
-  version = "2024.10.117";
+  version = "2025.4.101";
 
   plat =
     {
@@ -20,9 +20,9 @@ let
 
   hash =
     {
-      aarch64-linux = "sha256-rBoSdbZhOnpX7mr7Uz5XuO5PB4PKcNMPQP9NqCwiIBc=";
-      armv7l-linux = "sha256-8XZ3dpYgHCpo5HjDF4R+U5bO6Fidsf0PlEhOoRB1JA0=";
-      x86_64-linux = "sha256-+VxNxSn4awChWZfsICSiyhoTkEjSz4Ft/Wrech1dY14=";
+      aarch64-linux = "sha256-cdRSEjyOo8/HOrvsj3Cdw2YkTRDsOkPpzhhwuBjTmGg=";
+      armv7l-linux = "sha256-P1h8R8F+W2s/wzIjjs12fMuC0jL/95Ty6ujJHo3mhnY=";
+      x86_64-linux = "sha256-CFfUIvs5P5k4FayMb5+LB+ch1RBvOJq4LyfkbcnmPAc=";
     }
     .${stdenv.hostPlatform.system};
 
