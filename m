From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] jo: add changelog
Date: Sat, 17 May 2025 17:52:11 +0000
Message-ID: <408071.patch.e533a48e6772@nixpkgs.nixlore.dev>
In-Reply-To: <408071@nixpkgs.nixlore.dev>
References: <408071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408071/commits/e533a48e6772c4ee18e6f70249074647a53a3d65
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jo/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/jo/jo/package.nix b/pkgs/by-name/jo/jo/package.nix
index 03e86e4be9ab..cbfcb5257e69 100644
--- a/pkgs/by-name/jo/jo/package.nix
+++ b/pkgs/by-name/jo/jo/package.nix
@@ -43,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Small utility to create JSON objects";
     homepage = "https://github.com/jpmens/jo";
+    changelog = "https://github.com/jpmens/jo/blob/${finalAttrs.version}/ChangeLog";
     mainProgram = "jo";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
