From: "Defelo" <elodef42@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rtl8821ce: add defelo to maintainers
Date: Thu, 16 May 2024 17:40:38 +0000
Message-ID: <312271.patch.8d34974a017d@nixpkgs.nixlore.dev>
In-Reply-To: <312271@nixpkgs.nixlore.dev>
References: <312271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312271/commits/8d34974a017d3cf7b0cedbfeafe16ba4a830a32f
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtl8821ce/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/rtl8821ce/default.nix b/pkgs/os-specific/linux/rtl8821ce/default.nix
index 91b0391dcbc3..a02a355e1a05 100644
--- a/pkgs/os-specific/linux/rtl8821ce/default.nix
+++ b/pkgs/os-specific/linux/rtl8821ce/default.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/tomaspinho/rtl8821ce";
     license = licenses.gpl2Only;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ hhm ];
+    maintainers = with maintainers; [ hhm defelo ];
     broken = stdenv.isAarch64 || ((lib.versions.majorMinor kernel.version) == "5.4" && kernel.isHardened);
   };
 }
