From: "Reno Dakota" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/30] lomiri.lomiri-system-settings-unwrapped: fix strict deps
Date: Thu, 04 Jul 2024 12:09:41 +0000
Message-ID: <324545.patch.cabdc892648e@nixpkgs.nixlore.dev>
In-Reply-To: <324545@nixpkgs.nixlore.dev>
References: <324545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324545/commits/cabdc892648e7fd27f03a45adae9ae0f5b1ce9bd
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add qtdeclarative to nativeBuildInputs
---
 .../lomiri/applications/lomiri-system-settings/default.nix       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/lomiri/applications/lomiri-system-settings/default.nix b/pkgs/desktops/lomiri/applications/lomiri-system-settings/default.nix
index 3025e86f6a70..6179fc5a59c5 100644
--- a/pkgs/desktops/lomiri/applications/lomiri-system-settings/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri-system-settings/default.nix
@@ -127,6 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib # glib-compile-schemas
     intltool
     pkg-config
+    qtdeclarative
     validatePkgConfig
   ];
 
