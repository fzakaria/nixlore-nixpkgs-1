From: "Martin Wimpress" <304639+flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/applications/virtualization/quickgui/default.nix
Date: Sat, 29 Jun 2024 14:02:14 +0000
Message-ID: <323381.patch.0f9d7b70d062@nixpkgs.nixlore.dev>
In-Reply-To: <323381@nixpkgs.nixlore.dev>
References: <323381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323381/commits/0f9d7b70d062f1090386ee9d4d8173b85dd3e026
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/virtualization/quickgui/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/virtualization/quickgui/default.nix b/pkgs/applications/virtualization/quickgui/default.nix
index dfbb801c0499..b607c9ed09eb 100644
--- a/pkgs/applications/virtualization/quickgui/default.nix
+++ b/pkgs/applications/virtualization/quickgui/default.nix
@@ -6,9 +6,6 @@
 , quickemu
 , zenity
 }:
-let
-  runtimeBinDependencies = [ quickemu zenity ];
-in
 flutter.buildFlutterApplication rec {
   pname = "quickgui";
   version = "1.2.10";
