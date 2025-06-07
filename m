From: "SnO2WMaN" <me@sno2wman.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop sno2wman
Date: Sat, 07 Jun 2025 11:31:03 +0000
Message-ID: <414721.patch.6bd398a5bf0d@nixpkgs.nixlore.dev>
In-Reply-To: <414721@nixpkgs.nixlore.dev>
References: <414721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414721/commits/6bd398a5bf0d40fd3eea3a1d9137d2fd03779be7
X-GitHub-Login: SnO2WMaN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/killport/package.nix | 2 +-
 pkgs/by-name/ya/yamlfmt/package.nix  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ki/killport/package.nix b/pkgs/by-name/ki/killport/package.nix
index 729c2617d088..eff778436786 100644
--- a/pkgs/by-name/ki/killport/package.nix
+++ b/pkgs/by-name/ki/killport/package.nix
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Command-line tool to easily kill processes running on a specified port";
     homepage = "https://github.com/jkfran/killport";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ sno2wman ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "killport";
   };
 })
diff --git a/pkgs/by-name/ya/yamlfmt/package.nix b/pkgs/by-name/ya/yamlfmt/package.nix
index 937b4c764616..d1e4b2e5c051 100644
--- a/pkgs/by-name/ya/yamlfmt/package.nix
+++ b/pkgs/by-name/ya/yamlfmt/package.nix
@@ -35,7 +35,7 @@ buildGoModule rec {
     homepage = "https://github.com/google/yamlfmt";
     changelog = "https://github.com/google/yamlfmt/releases/tag/v${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ sno2wman ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "yamlfmt";
   };
 }
