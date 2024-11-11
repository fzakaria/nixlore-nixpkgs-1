From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lock-fancy-rapid: format
Date: Mon, 11 Nov 2024 10:30:55 +0000
Message-ID: <355172.patch.0cad833c26de@nixpkgs.nixlore.dev>
In-Reply-To: <355172@nixpkgs.nixlore.dev>
References: <355172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355172/commits/0cad833c26de39d81c58d17c4a682613ceb91cca
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/lock-fancy-rapid.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/i3/lock-fancy-rapid.nix b/pkgs/applications/window-managers/i3/lock-fancy-rapid.nix
index 84b1800b1f9d..b5ae5c720d7a 100644
--- a/pkgs/applications/window-managers/i3/lock-fancy-rapid.nix
+++ b/pkgs/applications/window-managers/i3/lock-fancy-rapid.nix
@@ -1,4 +1,10 @@
-{ lib, stdenv, fetchFromGitHub, xorg, i3lock }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  xorg,
+  i3lock,
+}:
 
 stdenv.mkDerivation {
   pname = "i3lock-fancy-rapid";
