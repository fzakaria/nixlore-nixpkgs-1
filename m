From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] opencloud-desktop-shell-integration-resources: set dontWrapQtApps
Date: Fri, 13 Jun 2025 20:06:16 +0000
Message-ID: <416534.patch.7269cf23497d@nixpkgs.nixlore.dev>
In-Reply-To: <416534@nixpkgs.nixlore.dev>
References: <416534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416534/commits/7269cf23497dc6a4464ae8cc504bd77e6b10c4a6
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opencloud-desktop-shell-integration-resources/package.nix   | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/opencloud-desktop-shell-integration-resources/package.nix b/pkgs/by-name/op/opencloud-desktop-shell-integration-resources/package.nix
index 13a9c593090d..4e1e61333455 100644
--- a/pkgs/by-name/op/opencloud-desktop-shell-integration-resources/package.nix
+++ b/pkgs/by-name/op/opencloud-desktop-shell-integration-resources/package.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation rec {
     cmake
   ];
 
+  dontWrapQtApps = true;
+
   meta = {
     description = "Shared assets for OpenCloud desktop shell integrations";
     homepage = "https://github.com/opencloud-eu/desktop-shell-integration-resources";
