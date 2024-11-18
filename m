From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] onthespot: add ryand56 as maintainer
Date: Mon, 18 Nov 2024 06:04:31 +0000
Message-ID: <356878.patch.04072e358206@nixpkgs.nixlore.dev>
In-Reply-To: <356878@nixpkgs.nixlore.dev>
References: <356878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356878/commits/04072e358206d63334349475e50fcc9dd64d9ac2
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onthespot/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/on/onthespot/package.nix b/pkgs/by-name/on/onthespot/package.nix
index 86bd42383db6..4ab6d14f59c0 100644
--- a/pkgs/by-name/on/onthespot/package.nix
+++ b/pkgs/by-name/on/onthespot/package.nix
@@ -79,7 +79,10 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/casualsnek/onthespot";
     changelog = "https://github.com/casualsnek/onthespot/releases/tag/v${version}";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ onny ];
+    maintainers = with lib.maintainers; [
+      onny
+      ryand56
+    ];
     platforms = lib.platforms.linux;
     mainProgram = "onthespot_gui";
   };
