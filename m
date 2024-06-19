From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] oo7: add meta.changelog
Date: Wed, 19 Jun 2024 21:52:17 +0000
Message-ID: <321123.patch.539fd3578f2a@nixpkgs.nixlore.dev>
In-Reply-To: <321123@nixpkgs.nixlore.dev>
References: <321123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321123/commits/539fd3578f2a2f0d8951d164d6f651bcd189a203
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oo/oo7/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/oo/oo7/package.nix b/pkgs/by-name/oo/oo7/package.nix
index a47b2c9f2f17..a126a27fd107 100644
--- a/pkgs/by-name/oo/oo7/package.nix
+++ b/pkgs/by-name/oo/oo7/package.nix
@@ -49,6 +49,7 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "James Bond went on a new mission as a Secret Service provider";
     homepage = "https://github.com/bilelmoussaoui/oo7";
+    changelog = "https://github.com/bilelmoussaoui/oo7/releases/tag/${src.rev}";
     license = licenses.mit;
     maintainers = with maintainers; [
       getchoo
