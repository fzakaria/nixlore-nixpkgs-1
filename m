From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lavalauncher: set strictDeps
Date: Sat, 07 Sep 2024 02:44:31 +0000
Message-ID: <340239.patch.08573721b88b@nixpkgs.nixlore.dev>
In-Reply-To: <340239@nixpkgs.nixlore.dev>
References: <340239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340239/commits/08573721b88bd93a35506fedd71672c3be68586a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lavalauncher/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/la/lavalauncher/package.nix b/pkgs/by-name/la/lavalauncher/package.nix
index aaaae6de6b5c..e3c745f55740 100644
--- a/pkgs/by-name/la/lavalauncher/package.nix
+++ b/pkgs/by-name/la/lavalauncher/package.nix
@@ -45,6 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
     wayland-protocols
   ];
 
+  strictDeps = true;
+
   meta = {
     homepage = "https://git.sr.ht/~leon_plickat/lavalauncher";
     description = "Simple launcher panel for Wayland desktops";
