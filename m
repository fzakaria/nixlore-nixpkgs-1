From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] proxmox-backup-client: drop unused `pkg-config` buildInput
Date: Tue, 10 Jun 2025 20:23:34 +0000
Message-ID: <415684.patch.6bc9f0fbe3ce@nixpkgs.nixlore.dev>
In-Reply-To: <415684@nixpkgs.nixlore.dev>
References: <415684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415684/commits/6bc9f0fbe3ce39abface640e00fb01484d10aa22
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/pr/proxmox-backup-client/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pr/proxmox-backup-client/package.nix b/pkgs/by-name/pr/proxmox-backup-client/package.nix
index 9ac5e32ae4f4..24b5b2a23997 100644
--- a/pkgs/by-name/pr/proxmox-backup-client/package.nix
+++ b/pkgs/by-name/pr/proxmox-backup-client/package.nix
@@ -3,7 +3,6 @@
   fetchgit,
   fetchFromGitHub,
   rustPlatform,
-  pkg-config,
   pkgconf,
   openssl,
   fuse3,
@@ -152,7 +151,6 @@ rustPlatform.buildRustPackage {
   REPOID = "";
 
   nativeBuildInputs = [
-    pkg-config
     pkgconf
     rustPlatform.bindgenHook
     installShellFiles
