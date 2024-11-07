From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] identity: add meta.changelog
Date: Thu, 07 Nov 2024 20:58:18 +0000
Message-ID: <354325.patch.6e91bba94d11@nixpkgs.nixlore.dev>
In-Reply-To: <354325@nixpkgs.nixlore.dev>
References: <354325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354325/commits/6e91bba94d11159626d5ab6eb23fdc619ee93adb
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/identity/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/id/identity/package.nix b/pkgs/by-name/id/identity/package.nix
index 1dc05c1c4ca1..1c3198cab71e 100644
--- a/pkgs/by-name/id/identity/package.nix
+++ b/pkgs/by-name/id/identity/package.nix
@@ -95,6 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Program for comparing multiple versions of an image or video";
     homepage = "https://gitlab.gnome.org/YaLTeR/identity";
+    changelog = "https://gitlab.gnome.org/YaLTeR/identity/-/releases/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ getchoo ];
     mainProgram = "identity";
