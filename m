From: "Cynthia Fox" <cyntheticfox@gh0st.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nheko: Add meta.mainProgram
Date: Fri, 01 Dec 2023 18:13:55 +0000
Message-ID: <271500.patch.7c7ba6877315@nixpkgs.nixlore.dev>
In-Reply-To: <271500@nixpkgs.nixlore.dev>
References: <271500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271500/commits/7c7ba6877315b114adb8408cefb75799d88399ae
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Cynthia Fox <cyntheticfox@gh0st.sh>
---
 .../applications/networking/instant-messengers/nheko/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
index acc6f8948fc0..45c7e556a71d 100644
--- a/pkgs/applications/networking/instant-messengers/nheko/default.nix
+++ b/pkgs/applications/networking/instant-messengers/nheko/default.nix
@@ -109,6 +109,7 @@ stdenv.mkDerivation rec {
     description = "Desktop client for the Matrix protocol";
     homepage = "https://github.com/Nheko-Reborn/nheko";
     license = licenses.gpl3Plus;
+    mainProgram = "nheko";
     maintainers = with maintainers; [ ekleog fpletz ];
     platforms = platforms.all;
     # Should be fixable if a higher clang version is used, see:
