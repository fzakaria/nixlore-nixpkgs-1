From: "Cynthia Fox" <cyntheticfox@gh0st.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] light: Add `meta.mainProgram`
Date: Sun, 03 Dec 2023 18:03:39 +0000
Message-ID: <271902.patch.be6990f00358@nixpkgs.nixlore.dev>
In-Reply-To: <271902@nixpkgs.nixlore.dev>
References: <271902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271902/commits/be6990f00358e23b51af11ac265fea9ec0015d55
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `meta.mainProgram` for use with `lib.getExe`.

(cherry picked from commit 1e45e593b3a2fccde703896713c9e2f43c4ec7a6)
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
