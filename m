From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] cosmic-files: add `meta.mainProgram`
Date: Thu, 06 Mar 2025 00:27:35 +0000
Message-ID: <387450.patch.a2dd5f5b2a79@nixpkgs.nixlore.dev>
In-Reply-To: <387450@nixpkgs.nixlore.dev>
References: <387450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387450/commits/a2dd5f5b2a799d53f2078be6aa527efd6cfef2ba
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-files/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/cosmic-files/package.nix b/pkgs/by-name/co/cosmic-files/package.nix
index 618b6767745b..7951c9f82d9d 100644
--- a/pkgs/by-name/co/cosmic-files/package.nix
+++ b/pkgs/by-name/co/cosmic-files/package.nix
@@ -93,6 +93,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/pop-os/cosmic-files";
     description = "File Manager for the COSMIC Desktop Environment";
     license = lib.licenses.gpl3Only;
+    mainProgram = "cosmic-files";
     maintainers = with lib.maintainers; [
       ahoneybun
       nyabinary
