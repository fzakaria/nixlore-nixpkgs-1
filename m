From: "Bradley Nelson" <BCNelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/by-name/md/mdns-reflector/package.nix
Date: Sun, 25 Feb 2024 07:08:15 +0000
Message-ID: <291303.patch.9f8e4991887c@nixpkgs.nixlore.dev>
In-Reply-To: <291303@nixpkgs.nixlore.dev>
References: <291303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291303/commits/9f8e4991887c772c7328a1c31d74ea27fb595c96
X-GitHub-Login: BCNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: lolbinarycat <dogedoge61+github@gmail.com>
---
 pkgs/by-name/md/mdns-reflector/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/md/mdns-reflector/package.nix b/pkgs/by-name/md/mdns-reflector/package.nix
index f1786015305f..9dbfe3d2e610 100644
--- a/pkgs/by-name/md/mdns-reflector/package.nix
+++ b/pkgs/by-name/md/mdns-reflector/package.nix
@@ -1,4 +1,9 @@
-{ stdenv, fetchFromGitHub, unstableGitUpdater, cmake, lib }: stdenv.mkDerivation rec {
+{ stdenv
+, fetchFromGitHub
+, unstableGitUpdater
+, cmake
+, lib
+}: stdenv.mkDerivation rec {
   pname = "mdns-reflector";
   version = "unstable-2023-09-15";
   src = fetchFromGitHub {
