From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] zmusic: add Gliczy as maintainer
Date: Sat, 12 Oct 2024 10:49:37 +0000
Message-ID: <348072.patch.e8ab09226bd5@nixpkgs.nixlore.dev>
In-Reply-To: <348072@nixpkgs.nixlore.dev>
References: <348072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348072/commits/e8ab09226bd583597313b2b42c3fe231f0be039a
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/zmusic/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/zmusic/default.nix b/pkgs/development/libraries/zmusic/default.nix
index f643608b8219..6c7c04f4a648 100644
--- a/pkgs/development/libraries/zmusic/default.nix
+++ b/pkgs/development/libraries/zmusic/default.nix
@@ -66,6 +66,7 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [
       azahi
       lassulus
+      Gliczy
     ];
   };
 }
