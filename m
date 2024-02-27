From: "Tom Hall" <tahall256@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arianna: add missing runtime dependency
Date: Tue, 27 Feb 2024 20:41:29 +0000
Message-ID: <291919.patch.b34a2d7c44fd@nixpkgs.nixlore.dev>
In-Reply-To: <291919@nixpkgs.nixlore.dev>
References: <291919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291919/commits/b34a2d7c44fd3eda2507d07c36b009564eabce81
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fb19dea01f706276f5db1efca4ced9286a70b876)
---
 pkgs/applications/kde/arianna.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/kde/arianna.nix b/pkgs/applications/kde/arianna.nix
index e1a099800380..fe3038789a23 100644
--- a/pkgs/applications/kde/arianna.nix
+++ b/pkgs/applications/kde/arianna.nix
@@ -16,6 +16,7 @@
 , kfilemetadata
 , ki18n
 , kirigami-addons
+, kitemmodels
 , kquickcharts
 , kwindowsystem
 , qqc2-desktop-style
@@ -44,6 +45,7 @@ mkDerivation {
     kfilemetadata
     ki18n
     kirigami-addons
+    kitemmodels
     kquickcharts
     kwindowsystem
     qqc2-desktop-style
