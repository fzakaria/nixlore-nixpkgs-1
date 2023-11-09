From: "Martino Fontana" <tinozzo123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] readarr: add mainProgram
Date: Thu, 09 Nov 2023 14:36:43 +0000
Message-ID: <266472.patch.00ca7440380e@nixpkgs.nixlore.dev>
In-Reply-To: <266472@nixpkgs.nixlore.dev>
References: <266472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266472/commits/00ca7440380e7ee584dfb72e4d1441c80832422e
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/readarr/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/readarr/default.nix b/pkgs/servers/readarr/default.nix
index a2efdb1e1be7..e41ec383a9bf 100644
--- a/pkgs/servers/readarr/default.nix
+++ b/pkgs/servers/readarr/default.nix
@@ -46,6 +46,7 @@ in stdenv.mkDerivation rec {
     homepage = "https://readarr.com";
     license = licenses.gpl3;
     maintainers = [ maintainers.jocelynthode ];
+    mainProgram = "Readarr";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" ];
   };
