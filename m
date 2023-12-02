From: "Cynthia Fox" <cyntheticfox@gh0st.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] light: Add `meta.mainProgram`
Date: Sat, 02 Dec 2023 16:02:34 +0000
Message-ID: <271705.patch.1e45e593b3a2@nixpkgs.nixlore.dev>
In-Reply-To: <271705@nixpkgs.nixlore.dev>
References: <271705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271705/commits/1e45e593b3a2fccde703896713c9e2f43c4ec7a6
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `meta.mainProgram` for use with `lib.getExe`.
---
 pkgs/os-specific/linux/light/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/light/default.nix b/pkgs/os-specific/linux/light/default.nix
index 6caa8e394508..5a5064719fef 100644
--- a/pkgs/os-specific/linux/light/default.nix
+++ b/pkgs/os-specific/linux/light/default.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation rec {
     description = "GNU/Linux application to control backlights";
     homepage = "https://haikarainen.github.io/light/";
     license = lib.licenses.gpl3;
+    mainProgram = "light";
     maintainers = with lib.maintainers; [ puffnfresh dtzWill ];
     platforms = lib.platforms.linux;
   };
