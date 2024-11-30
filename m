From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] codeium: correct meta.mainProgram
Date: Sat, 30 Nov 2024 16:21:39 +0000
Message-ID: <360477.patch.76ba7a02ba23@nixpkgs.nixlore.dev>
In-Reply-To: <360477@nixpkgs.nixlore.dev>
References: <360477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360477/commits/76ba7a02ba23fa824e43761f27e8f86aee10b478
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codeium/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/codeium/package.nix b/pkgs/by-name/co/codeium/package.nix
index 58b93108c275..1b51938dd97a 100644
--- a/pkgs/by-name/co/codeium/package.nix
+++ b/pkgs/by-name/co/codeium/package.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = homepage;
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [ anpin ];
-    mainProgram = "codeium";
+    mainProgram = "codeium_language_server";
     platforms = [
       "aarch64-darwin"
       "aarch64-linux"
