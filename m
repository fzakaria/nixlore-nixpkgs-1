From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.jurialmunkey: 0.2.21 -> 0.2.28
Date: Tue, 22 Apr 2025 01:26:47 +0000
Message-ID: <400710.patch.f372424e9ff2@nixpkgs.nixlore.dev>
In-Reply-To: <400710@nixpkgs.nixlore.dev>
References: <400710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400710/commits/f372424e9ff2cf59faed74041efe232e5f3adf40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kodi/addons/jurialmunkey/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/jurialmunkey/default.nix b/pkgs/applications/video/kodi/addons/jurialmunkey/default.nix
index ee3e7679fbd2..f2513e7b7311 100644
--- a/pkgs/applications/video/kodi/addons/jurialmunkey/default.nix
+++ b/pkgs/applications/video/kodi/addons/jurialmunkey/default.nix
@@ -9,13 +9,13 @@
 buildKodiAddon rec {
   pname = "jurialmunkey";
   namespace = "script.module.jurialmunkey";
-  version = "0.2.21";
+  version = "0.2.28";
 
   src = fetchFromGitHub {
     owner = "jurialmunkey";
     repo = namespace;
     rev = "v${version}";
-    hash = "sha256-vcYydVrcVJ7jaeFXCad7pgxvoZy63QLlRS3HO9GsmtU=";
+    hash = "sha256-3bT1mFzY28r3tzb5zrLKwLs83uotfKezI020SetJuso=";
   };
 
   propagatedBuildInputs = [
