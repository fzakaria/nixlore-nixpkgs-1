From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/fr/francis/package.nix
Date: Fri, 22 Mar 2024 21:58:35 +0000
Message-ID: <298182.patch.0759a5cffee1@nixpkgs.nixlore.dev>
In-Reply-To: <298182@nixpkgs.nixlore.dev>
References: <298182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298182/commits/0759a5cffee1fa0b53446e487e1246afa11af58e
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/francis/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/francis/package.nix b/pkgs/by-name/fr/francis/package.nix
index 25befa2669e3..95a25ea95a29 100644
--- a/pkgs/by-name/fr/francis/package.nix
+++ b/pkgs/by-name/fr/francis/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
   ];
 
   meta = with lib; {
-    description = "Francis uses the well-known pomodoro technique to help you get more productive";
+    description = "Using the well-known pomodoro technique to help you get more productive";
     homepage = "https://apps.kde.org/francis/";
     license = with licenses; [ bsd2 bsd3 cc0 lgpl2Plus lgpl21Plus gpl3Plus ];
     mainProgram = "francis";
