From: "DaniD3v" <sch220233@spengergasse.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] sddm-chili-theme: fix meta.platforms
Date: Sun, 01 Jun 2025 10:45:30 +0000
Message-ID: <412905.patch.6f5009dfe42e@nixpkgs.nixlore.dev>
In-Reply-To: <412905@nixpkgs.nixlore.dev>
References: <412905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412905/commits/6f5009dfe42e33ebc14bf78bfaad0f96881444e0
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sddm-chili-theme/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sd/sddm-chili-theme/package.nix b/pkgs/by-name/sd/sddm-chili-theme/package.nix
index 24fab822e025..78a4a34a8493 100644
--- a/pkgs/by-name/sd/sddm-chili-theme/package.nix
+++ b/pkgs/by-name/sd/sddm-chili-theme/package.nix
@@ -50,6 +50,8 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [ sents ];
     homepage = "https://github.com/MarianArlt/sddm-chili";
     description = "Chili login theme for SDDM";
+
+    platforms = lib.platforms.linux;
     longDescription = ''
       Chili is hot, just like a real chili!
       Spice up the login experience for your users, your family and yourself.
