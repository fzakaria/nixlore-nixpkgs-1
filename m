From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] tasks: add `changelog` to meta
Date: Sat, 15 Feb 2025 15:12:55 +0000
Message-ID: <382336.patch.e59e8e9ed339@nixpkgs.nixlore.dev>
In-Reply-To: <382336@nixpkgs.nixlore.dev>
References: <382336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382336/commits/e59e8e9ed3396b6f2ed16866a12db91c857704a6
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tasks/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ta/tasks/package.nix b/pkgs/by-name/ta/tasks/package.nix
index c1deb5f03f25..068ec21a4af6 100644
--- a/pkgs/by-name/ta/tasks/package.nix
+++ b/pkgs/by-name/ta/tasks/package.nix
@@ -88,6 +88,7 @@ rustPlatform.buildRustPackage rec {
   };
 
   meta = {
+    changelog = "https://github.com/cosmic-utils/tasks/releases/tag/${version}";
     description = "Simple task management application for the COSMIC desktop";
     homepage = "https://github.com/cosmic-utils/tasks";
     license = lib.licenses.gpl3Only;
