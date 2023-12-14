From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] Bump
Date: Thu, 14 Dec 2023 22:12:06 +0000
Message-ID: <274313.patch.0fe461fd9acb@nixpkgs.nixlore.dev>
In-Reply-To: <274313@nixpkgs.nixlore.dev>
References: <274313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274313/commits/0fe461fd9acb3362a920ac02b8b433bb45f74917
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simulide/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/si/simulide/package.nix b/pkgs/by-name/si/simulide/package.nix
index c50c91770570..2102cdc0f55f 100644
--- a/pkgs/by-name/si/simulide/package.nix
+++ b/pkgs/by-name/si/simulide/package.nix
@@ -67,6 +67,7 @@ gccStdenv.mkDerivation {
 
     export QMAKE_CC=$CC
     export QMAKE_CXX=$CXX
+    export QMAKE_CONF_COMPILER=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}g++asd
     export QMAKE_LINK=$LINK
 
     cat SimulIDE.pro
@@ -75,6 +76,7 @@ gccStdenv.mkDerivation {
   makeFlags = [
     "CC=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}gcc"
     "CXX=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}g++"
+    "QMAKE_CONF_COMPILER=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}g++asd"
     "LINK=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}g++"
     "CPP=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}cpp"
     "CXXCPP=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}cpp"
