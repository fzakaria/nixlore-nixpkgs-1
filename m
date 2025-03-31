From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] portaudio: provide changelog
Date: Mon, 31 Mar 2025 19:24:09 +0000
Message-ID: <394989.patch.0a35ad640c67@nixpkgs.nixlore.dev>
In-Reply-To: <394989@nixpkgs.nixlore.dev>
References: <394989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394989/commits/0a35ad640c6725265c2e5c0326775a1bfc4ac387
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portaudio/package.nix    | 1 +
 pkgs/by-name/po/portaudiocpp/package.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/by-name/po/portaudio/package.nix b/pkgs/by-name/po/portaudio/package.nix
index e8127fd98199..47aba24d744f 100644
--- a/pkgs/by-name/po/portaudio/package.nix
+++ b/pkgs/by-name/po/portaudio/package.nix
@@ -67,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Portable cross-platform Audio API";
     homepage = "https://www.portaudio.com/";
+    changelog = "https://github.com/PortAudio/portaudio/releases";
     # Not exactly a bsd license, but alike
     license = lib.licenses.mit;
     maintainers = [ ];
diff --git a/pkgs/by-name/po/portaudiocpp/package.nix b/pkgs/by-name/po/portaudiocpp/package.nix
index 03e8736b6a8d..56dfdee497bb 100644
--- a/pkgs/by-name/po/portaudiocpp/package.nix
+++ b/pkgs/by-name/po/portaudiocpp/package.nix
@@ -57,6 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "PortAudio C++ bindings";
     inherit (portaudio.meta)
       homepage
+      changelog
       license
       maintainers
       platforms
