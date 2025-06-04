From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.ffmpeg: add @momeemt to maintainers
Date: Wed, 04 Jun 2025 00:00:19 +0000
Message-ID: <413753.patch.38197073c4af@nixpkgs.nixlore.dev>
In-Reply-To: <413753@nixpkgs.nixlore.dev>
References: <413753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413753/commits/38197073c4af67857c225923273663f1604ca198
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ffmpeg/base.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ocaml-modules/ffmpeg/base.nix b/pkgs/development/ocaml-modules/ffmpeg/base.nix
index 516725238eee..b810f46bc7ba 100644
--- a/pkgs/development/ocaml-modules/ffmpeg/base.nix
+++ b/pkgs/development/ocaml-modules/ffmpeg/base.nix
@@ -17,6 +17,7 @@ rec {
     license = lib.licenses.lgpl21Only;
     maintainers = with lib.maintainers; [
       dandellion
+      momeemt
     ];
   };
 }
