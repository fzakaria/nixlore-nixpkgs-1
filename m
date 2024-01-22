From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alpine-make-vm-image: remove myself as maintainer
Date: Mon, 22 Jan 2024 12:21:45 +0000
Message-ID: <282885.patch.5ec31b61f81c@nixpkgs.nixlore.dev>
In-Reply-To: <282885@nixpkgs.nixlore.dev>
References: <282885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282885/commits/5ec31b61f81cf25a798f4bd1b63d0d6b809e0353
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/alpine-make-vm-image/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/virtualization/alpine-make-vm-image/default.nix b/pkgs/tools/virtualization/alpine-make-vm-image/default.nix
index 7d5b4933502c..0dd69313586b 100644
--- a/pkgs/tools/virtualization/alpine-make-vm-image/default.nix
+++ b/pkgs/tools/virtualization/alpine-make-vm-image/default.nix
@@ -29,7 +29,6 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://github.com/alpinelinux/alpine-make-vm-image";
     description = "Make customized Alpine Linux disk image for virtual machines";
-    maintainers = with maintainers; [ qyliss ];
     license = licenses.mit;
     platforms = platforms.unix;
     mainProgram = "alpine-make-vm-image";
