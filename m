From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apktool: add changelog to meta
Date: Sun, 07 Jan 2024 15:41:54 +0000
Message-ID: <279403.patch.1c712811fbff@nixpkgs.nixlore.dev>
In-Reply-To: <279403@nixpkgs.nixlore.dev>
References: <279403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279403/commits/1c712811fbffa66576c1087e3e30900087bf0a24
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 722357216e30d49b4f682bc697725b75d0857103)
---
 pkgs/development/tools/apktool/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/apktool/default.nix b/pkgs/development/tools/apktool/default.nix
index 8ba23227888b..e6b62a8e8417 100644
--- a/pkgs/development/tools/apktool/default.nix
+++ b/pkgs/development/tools/apktool/default.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "A tool for reverse engineering Android apk files";
     homepage = "https://ibotpeaches.github.io/Apktool/";
+    changelog = "https://github.com/iBotPeaches/Apktool/releases/tag/v${version}";
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.asl20;
     maintainers = with maintainers; [ offline ];
