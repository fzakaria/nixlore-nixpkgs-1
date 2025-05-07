From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] catspeak: update description
Date: Wed, 07 May 2025 14:01:38 +0000
Message-ID: <404932.patch.f2e8e954148b@nixpkgs.nixlore.dev>
In-Reply-To: <404932@nixpkgs.nixlore.dev>
References: <404932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404932/commits/f2e8e954148b814e4276d84f29016edc11c12f27
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>
---
 pkgs/by-name/ca/catspeak/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/catspeak/package.nix b/pkgs/by-name/ca/catspeak/package.nix
index 9aaa7de3cae8..371fc8ccc52c 100644
--- a/pkgs/by-name/ca/catspeak/package.nix
+++ b/pkgs/by-name/ca/catspeak/package.nix
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-8PATds7OaD7/8FQ6XDKrCMdTcpZwi453UYq9dX/sSBk=";
 
   meta = {
-    description = "A cowsay like program of a speaking cat, written in rust.";
+    description = "Cowsay like program of a speaking cat";
     homepage = "https://github.com/SchweGELBin/catspeak";
     changelog = "https://github.com/SchweGELBin/catspeak/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
