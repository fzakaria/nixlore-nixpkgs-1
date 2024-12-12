From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/forgejo,forgejo: Add pyrox0 as a maintainer
Date: Thu, 12 Dec 2024 19:52:12 +0000
Message-ID: <364703.patch.b80057964841@nixpkgs.nixlore.dev>
In-Reply-To: <364703@nixpkgs.nixlore.dev>
References: <364703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364703/commits/b80057964841d034bcbb119c4f76e4ad3c900437
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/forgejo.nix | 1 +
 pkgs/by-name/fo/forgejo/generic.nix     | 1 +
 2 files changed, 2 insertions(+)

diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
index a9f8126e5772..08e1b85a7544 100644
--- a/nixos/modules/services/misc/forgejo.nix
+++ b/nixos/modules/services/misc/forgejo.nix
@@ -840,5 +840,6 @@ in
   meta.maintainers = with lib.maintainers; [
     bendlas
     emilylange
+    pyrox0
   ];
 }
diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
index 3ca4393aace9..2a851e523d54 100644
--- a/pkgs/by-name/fo/forgejo/generic.nix
+++ b/pkgs/by-name/fo/forgejo/generic.nix
@@ -195,6 +195,7 @@ buildGoModule rec {
       bendlas
       adamcstephens
       marie
+      pyrox0
     ];
     broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "gitea";
