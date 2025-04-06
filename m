From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_09/14]_u-config:_add_mvs_as_co=E2=80=90maintainer?=
Date: Sun, 06 Apr 2025 18:23:12 +0000
Message-ID: <396618.patch.6ea7980112a9@nixpkgs.nixlore.dev>
In-Reply-To: <396618@nixpkgs.nixlore.dev>
References: <396618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396618/commits/6ea7980112a9a57ca56f55b617d6129a9ea6d562
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/u-/u-config/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/u-/u-config/package.nix b/pkgs/by-name/u-/u-config/package.nix
index 1e10abf3a4a8..710480e34185 100644
--- a/pkgs/by-name/u-/u-config/package.nix
+++ b/pkgs/by-name/u-/u-config/package.nix
@@ -133,7 +133,10 @@ stdenv.mkDerivation (
       description = "Smaller, simpler, portable pkg-config clone";
       homepage = "https://github.com/skeeto/u-config";
       license = lib.licenses.unlicense;
-      maintainers = with lib.maintainers; [ sigmanificient ];
+      maintainers = with lib.maintainers; [
+        sigmanificient
+        mvs
+      ];
       platforms = lib.platforms.all;
       mainProgram = "pkg-config";
     };
