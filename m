From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] umlet: add `meta.mainProgram` attribute
Date: Tue, 14 Nov 2023 17:58:32 +0000
Message-ID: <267498.patch.e018785126e5@nixpkgs.nixlore.dev>
In-Reply-To: <267498@nixpkgs.nixlore.dev>
References: <267498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267498/commits/e018785126e5b06956301ec1b6e4bf18701230b3
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/umlet/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/umlet/default.nix b/pkgs/tools/misc/umlet/default.nix
index 67cf61ebe5a1..ebc0ff3cd1a2 100644
--- a/pkgs/tools/misc/umlet/default.nix
+++ b/pkgs/tools/misc/umlet/default.nix
@@ -48,6 +48,7 @@ stdenv.mkDerivation {
     homepage = "https://www.umlet.com";
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.gpl3;
+    mainProgram = "umlet";
     maintainers = with maintainers; [ oxzi ];
     platforms = platforms.all;
   };
