From: "Alexander Lash" <167740+abl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] missing import
Date: Thu, 22 Aug 2024 22:25:23 +0000
Message-ID: <336636.patch.aab7db39d008@nixpkgs.nixlore.dev>
In-Reply-To: <336636@nixpkgs.nixlore.dev>
References: <336636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336636/commits/aab7db39d008f3542ce5d17e093939138f98d2d7
X-GitHub-Login: abl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otel-desktop-viewer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ot/otel-desktop-viewer/package.nix b/pkgs/by-name/ot/otel-desktop-viewer/package.nix
index a2a9f1941b84..e0755075061d 100644
--- a/pkgs/by-name/ot/otel-desktop-viewer/package.nix
+++ b/pkgs/by-name/ot/otel-desktop-viewer/package.nix
@@ -2,6 +2,7 @@
 , buildGoModule
 , fetchFromGitHub
 , testers
+, stdenv
 , otel-desktop-viewer
 }:
 
